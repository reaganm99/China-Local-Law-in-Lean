import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三十九条（节选）　城市管理行政主管部门对停车场进行监督检查时，有权采取下列措施：（一）查阅、复制有关文件和资料；（二）要求有关单位和个人就相关情况进行说明；（三）进入现场开展检查、勘测；（四）责令有关单位和个人停止违法行为。
逐项权利核对
-/
def check_35b11c7e1a24_39 : Rule := ⟨.right, "城市管理行政主管部门对停车场进行监督检查时，有权采取下列措施：", ["查阅、复制有关文件和资料", "要求有关单位和个人就相关情况进行说明", "进入现场开展检查、勘测", "责令有关单位和个人停止违法行为"]⟩
theorem rule_35b11c7e1a24_39 (e : Evidence) (k : Nat) (s : String) (h : check_35b11c7e1a24_39.items[k]? = some s) :
    (review check_35b11c7e1a24_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_35b11c7e1a24_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_35b11c7e1a24_39 e k s h, applicable check_35b11c7e1a24_39 e k s h⟩
example : probes check_35b11c7e1a24_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十一条（节选）　督学在教育督导中可以行使下列职权：（一）对被督导单位违反国家有关教育法律、法规、规章的行为提出批评与整改建议；（二）发现危及师生人身安全、侵犯师生合法权益、扰乱正常教学秩序等情况有权予以制止，并建议有关主管部门进行处理；（三）向本级人民政府、上级人民政府及其教育督导机构反映情况，提出意见和建议；（四）对被督导单位提出督导意见，并可视情况提出奖惩建议。
逐项职权核对
-/
def check_e4da6c259e93_11 : Rule := ⟨.power, "督学在教育督导中可以行使下列职权：", ["对被督导单位违反国家有关教育法律、法规、规章的行为提出批评与整改建议", "发现危及师生人身安全、侵犯师生合法权益、扰乱正常教学秩序等情况有权予以制止，并建议有关主管部门进行处理", "向本级人民政府、上级人民政府及其教育督导机构反映情况，提出意见和建议", "对被督导单位提出督导意见，并可视情况提出奖惩建议"]⟩
theorem rule_e4da6c259e93_11 (e : Evidence) (k : Nat) (s : String) (h : check_e4da6c259e93_11.items[k]? = some s) :
    (review check_e4da6c259e93_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e4da6c259e93_11 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_e4da6c259e93_11 e k s h, applicable check_e4da6c259e93_11 e k s h⟩
example : probes check_e4da6c259e93_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十条（节选）　科普工作者享有下列权利：（一）对科普工作提出意见和建议；（二）依法创办或参加科普组织，自主开展科普活动；（三）从事科普研究、创作，参加学术交流；（四）申请科普项目经费；（五）接受专业技术培训；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0ed205d25778_30 : Rule := ⟨.right, "科普工作者享有下列权利：", ["对科普工作提出意见和建议", "依法创办或参加科普组织，自主开展科普活动", "从事科普研究、创作，参加学术交流", "申请科普项目经费", "接受专业技术培训", "法律、法规规定的其他权利"]⟩
theorem rule_0ed205d25778_30 (e : Evidence) (k : Nat) (s : String) (h : check_0ed205d25778_30.items[k]? = some s) :
    (review check_0ed205d25778_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0ed205d25778_30 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0ed205d25778_30 e k s h, applicable check_0ed205d25778_30 e k s h⟩
example : probes check_0ed205d25778_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
