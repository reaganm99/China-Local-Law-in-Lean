import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第二十三条（节选）　禁止携带犬只进入下列场所或者区域：（一）禁止养犬区；（二）影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育馆、档案馆、展览馆等公共文化体育场所；（三）候车（机）室，出租汽车以外的公共交通工具；（四）法律、法规规定的其他公共区域。
按项核对明列禁止
-/
def check_87a1d7fc743c_23 : Rule :=
  ⟨"禁止携带犬只进入下列场所或者区域：", .ban, ["禁止养犬区", "影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育馆、档案馆、展览馆等公共文化体育场所", "候车（机）室，出租汽车以外的公共交通工具", "法律、法规规定的其他公共区域"]⟩
theorem rule_87a1d7fc743c_23 (i : Nat) (e : Evidence) :
    review check_87a1d7fc743c_23 i e = positive check_87a1d7fc743c_23.mode ↔
    e.scope check_87a1d7fc743c_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87a1d7fc743c_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87a1d7fc743c_23 i e
example : tests check_87a1d7fc743c_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当在村（居）民主要活动场所或者其他显著位置公布以下内容并及时更新：（一）网格名称及其区域范围；（二）网格工作人员的姓名和联系方式；（三）网格化服务管理事项受理平台、监督举报电话；（四）其他应当公布的信息。
按项核对办理要求
-/
def check_bd1c3c02e585_14 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当在村（居）民主要活动场所或者其他显著位置公布以下内容并及时更新：", .duty, ["网格名称及其区域范围", "网格工作人员的姓名和联系方式", "网格化服务管理事项受理平台、监督举报电话", "其他应当公布的信息"]⟩
theorem rule_bd1c3c02e585_14 (i : Nat) (e : Evidence) :
    review check_bd1c3c02e585_14 i e = positive check_bd1c3c02e585_14.mode ↔
    e.scope check_bd1c3c02e585_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd1c3c02e585_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd1c3c02e585_14 i e
example : tests check_bd1c3c02e585_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
