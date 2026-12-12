import Std

/- 《杭州市地名管理办法》
杭州市人民代表大会常务委员会 · 索引公布日 2001-01-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市地名管理办法»

/- 原文
第二十一条　居住区名称、本办法第三条第（五）、（七）、（九）项所列地名的申报人应当在领取建设工程规划许可证后，申领建设工程竣工规划验收合格证前办理地名申报手续。
-/

/- 指定地名申报的办理时段。对本条所列地名，以可排序时点表示许可领取、地名申报和验收合格证申领 -/
def nameFilingInWindow (permitReceived nameFiled acceptanceRequested : Nat) : Prop :=
  permitReceived < nameFiled ∧ nameFiled < acceptanceRequested

theorem no_name_filing_window_when_order_reversed
    (permitReceived nameFiled acceptanceRequested : Nat)
    (reversed : acceptanceRequested ≤ permitReceived) :
    ¬ nameFilingInWindow permitReceived nameFiled acceptanceRequested := by
  intro valid
  exact (Nat.not_lt_of_ge reversed) (Nat.lt_trans valid.1 valid.2)

example : nameFilingInWindow 1 2 3 := by
  unfold nameFilingInWindow
  decide

example : ¬ nameFilingInWindow 1 3 3 := by
  unfold nameFilingInWindow
  decide

/- 原文
第二十五条　除门牌号、住宅楼幢号外，依法批准命名、更名和注销的地名，市或者区、县（市）地名主管部门应当自批准或者注销之日起三个月内向社会公布。
-/

/- 批准命名、更名和注销后的公布。门牌号和住宅楼幢号均为例外，其他依法批准命名、更名和注销地名须在三个月内公布 -/
inductive PublishedNameKind
  | streetNumber | residentialBuildingNumber | other

def timelyNamePublication
    (kind : PublishedNameKind) (approvedOrCancelled : Bool)
    (publicationWithinThreeMonths : Bool) : Bool :=
  match kind with
  | .streetNumber | .residentialBuildingNumber => true
  | .other => !approvedOrCancelled || publicationWithinThreeMonths

theorem unpublished_non_exempt_name_fails :
    timelyNamePublication .other true false = false := rfl

example : timelyNamePublication .streetNumber true false = true := rfl
example : timelyNamePublication .other true true = true := rfl
example : timelyNamePublication .other true false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市地名管理办法»
