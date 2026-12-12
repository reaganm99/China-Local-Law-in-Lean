import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十四条（节选）　市、县人民政府可以采用下列方式支持和鼓励社会资本投资建设公共停车场：（一）给予适当的资金补助或者补贴；（二）以招标、拍卖等方式取得土地使用权的，在不减少停车泊位的情况下，配建一定比例的附属商业设施；（三）依法给予税费减免等优惠。
逐项权限核对
-/
def check_878f8b2750ab_14 : Rule := ⟨.option, "市、县人民政府可以采用下列方式支持和鼓励社会资本投资建设公共停车场：", ["给予适当的资金补助或者补贴", "以招标、拍卖等方式取得土地使用权的，在不减少停车泊位的情况下，配建一定比例的附属商业设施", "依法给予税费减免等优惠"]⟩
theorem rule_878f8b2750ab_14 (e : Evidence) (k : Nat) (s : String) (h : check_878f8b2750ab_14.items[k]? = some s) :
    (review check_878f8b2750ab_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_878f8b2750ab_14 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_878f8b2750ab_14 e k s h, applicable check_878f8b2750ab_14 e k s h⟩
example : probes check_878f8b2750ab_14 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十四条（节选）　城市管理部门对停车场进行监督检查时，可以采取下列措施：（一）查阅、复制有关文件和资料；（二）要求有关单位和个人就相关情况进行说明；（三）进入现场开展检查、勘测;（四）责令有关单位和个人停止违法行为。
逐项权限核对
-/
def check_878f8b2750ab_34 : Rule := ⟨.option, "城市管理部门对停车场进行监督检查时，可以采取下列措施：", ["查阅、复制有关文件和资料", "要求有关单位和个人就相关情况进行说明", "进入现场开展检查、勘测", "责令有关单位和个人停止违法行为"]⟩
theorem rule_878f8b2750ab_34 (e : Evidence) (k : Nat) (s : String) (h : check_878f8b2750ab_34.items[k]? = some s) :
    (review check_878f8b2750ab_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_878f8b2750ab_34 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_878f8b2750ab_34 e k s h, applicable check_878f8b2750ab_34 e k s h⟩
example : probes check_878f8b2750ab_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
