import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第三十三条（节选）　价格主管部门应当会同财政部门、交通运输主管部门建立公共汽车客运票价与运营企业运营成本和政府补贴的联动机制，
会同机构与办理环节
-/
def check_deb1de553f84_33 : Rule :=
  ⟨"价格主管部门应当", "财政部门、交通运输主管部门", "建立公共汽车客运票价与运营企业运营成本和政府补贴的联动机制", false⟩
theorem rule_deb1de553f84_33 (e : Evidence) :
    review check_deb1de553f84_33 e = .matched ↔ confirmed check_deb1de553f84_33 e :=
  matched_iff check_deb1de553f84_33 e
example : tests check_deb1de553f84_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十六条（节选）　市生态环境行政主管部门会同有关部门确定监测孔的位置，
会同机构与办理环节
-/
def check_db0e6432d667_26 : Rule :=
  ⟨"市生态环境行政主管部门", "有关部门", "确定监测孔的位置", false⟩
theorem rule_db0e6432d667_26 (e : Evidence) :
    review check_db0e6432d667_26 e = .matched ↔ confirmed check_db0e6432d667_26 e :=
  matched_iff check_db0e6432d667_26 e
example : tests check_db0e6432d667_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十八条（节选）　科学技术主管部门会同有关部门建立资源汇聚、开放共享、分工协作的科技成果转化公共服务平台，
会同机构与办理环节
-/
def check_545fe7bb1520_18 : Rule :=
  ⟨"科学技术主管部门", "有关部门", "建立资源汇聚、开放共享、分工协作的科技成果转化公共服务平台", false⟩
theorem rule_545fe7bb1520_18 (e : Evidence) :
    review check_545fe7bb1520_18 e = .matched ↔ confirmed check_545fe7bb1520_18 e :=
  matched_iff check_545fe7bb1520_18 e
example : tests check_545fe7bb1520_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
