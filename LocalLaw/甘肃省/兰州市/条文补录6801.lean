import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十二条（节选）　古梨树保护管理机构组织专家对古梨树树龄进行鉴定，
分工和事项分别核对
-/
def check_452a65d7b3fd_12 : Rule :=
  ⟨"古梨树保护管理机构", "", .organize, none, "专家对古梨树树龄进行鉴定"⟩
theorem rule_452a65d7b3fd_12 (e : Evidence) :
    review check_452a65d7b3fd_12 e = .matched ↔ confirmed check_452a65d7b3fd_12 e :=
  matched_iff check_452a65d7b3fd_12 e
example : tests check_452a65d7b3fd_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十三条（节选）　林权所有单位负责义务植树所需的苗本的供给并提供技术服务，
分工和事项分别核对
-/
def check_dfee331216e8_13 : Rule :=
  ⟨"林权所有单位", "", .responsible, none, "义务植树所需的苗本的供给并提供技术服务"⟩
theorem rule_dfee331216e8_13 (e : Evidence) :
    review check_dfee331216e8_13 e = .matched ↔ confirmed check_dfee331216e8_13 e :=
  matched_iff check_dfee331216e8_13 e
example : tests check_dfee331216e8_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第十四条（节选）　工商行政管理部门负责犬只经营者的工商登记，
分工和事项分别核对
-/
def check_f2baaa8d7e87_14 : Rule :=
  ⟨"工商行政管理部门", "", .responsible, none, "犬只经营者的工商登记"⟩
theorem rule_f2baaa8d7e87_14 (e : Evidence) :
    review check_f2baaa8d7e87_14 e = .matched ↔ confirmed check_f2baaa8d7e87_14 e :=
  matched_iff check_f2baaa8d7e87_14 e
example : tests check_f2baaa8d7e87_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第五条（节选）　市城市节约用水主管部门主管全市城市节约用水的监督管理工作，
分工和明示地域核对
-/
def check_56c3efcd5cb8_5 : Rule :=
  ⟨"市城市节约用水主管部门", "", .inCharge, (some "全市"), "城市节约用水的监督管理工作"⟩
theorem rule_56c3efcd5cb8_5 (e : Evidence) :
    review check_56c3efcd5cb8_5 e = .matched ↔ confirmed check_56c3efcd5cb8_5 e :=
  matched_iff check_56c3efcd5cb8_5 e
example : tests check_56c3efcd5cb8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第八条（节选）　(五)协同市人民政府有关部门负责高新区内的计划、财政、人事、劳动和社会保障、土地、规划、城建、房产、民政、科技、教育、文化、卫生等经济、行政和社会事务的管理；
分工和事项分别核对
-/
def check_946244cafcce_8 : Rule :=
  ⟨"(五)协同市人民政府有关部门", "", .responsible, none, "高新区内的计划、财政、人事、劳动和社会保障、土地、规划、城建、房产、民政、科技、教育、文化、卫生等经济、行政和社会事务的管理"⟩
theorem rule_946244cafcce_8 (e : Evidence) :
    review check_946244cafcce_8 e = .matched ↔ confirmed check_946244cafcce_8 e :=
  matched_iff check_946244cafcce_8 e
example : tests check_946244cafcce_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
