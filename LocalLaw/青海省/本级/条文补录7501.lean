import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第三十五条（节选）　本省司法鉴定业务的收费管理办法、收费项目和标准，由省人民政府司法行政部门会同省价格主管部门制定。
会同机构与办理环节
-/
def check_10e746c3e530_35 : Rule :=
  ⟨"本省司法鉴定业务的收费管理办法、收费项目和标准，由省人民政府司法行政部门", "省价格主管部门", "制定", false⟩
theorem rule_10e746c3e530_35 (e : Evidence) :
    review check_10e746c3e530_35 e = .matched ↔ confirmed check_10e746c3e530_35 e :=
  matched_iff check_10e746c3e530_35 e
example : tests check_10e746c3e530_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十条（节选）　评标专家及专家库的管理办法，由省政务服务监管部门会同省发展改革部门制定。
会同机构与办理环节
-/
def check_d9776e78a871_20 : Rule :=
  ⟨"评标专家及专家库的管理办法，由省政务服务监管部门", "省发展改革部门", "制定", false⟩
theorem rule_d9776e78a871_20 (e : Evidence) :
    review check_d9776e78a871_20 e = .matched ↔ confirmed check_d9776e78a871_20 e :=
  matched_iff check_d9776e78a871_20 e
example : tests check_d9776e78a871_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四十二条（节选）　具体办法由省人民政府民政主管部门会同财政主管部门制定。
会同机构与办理环节
-/
def check_655de84c6799_42 : Rule :=
  ⟨"具体办法由省人民政府民政主管部门", "财政主管部门", "制定", false⟩
theorem rule_655de84c6799_42 (e : Evidence) :
    review check_655de84c6799_42 e = .matched ↔ confirmed check_655de84c6799_42 e :=
  matched_iff check_655de84c6799_42 e
example : tests check_655de84c6799_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十五条（节选）　测绘行政主管部门会同本级土地行政主管部门编制本行政区域的地籍测绘规划，
会同机构与办理环节
-/
def check_21a7bf31c675_15 : Rule :=
  ⟨"测绘行政主管部门", "本级土地行政主管部门", "编制本行政区域的地籍测绘规划", false⟩
theorem rule_21a7bf31c675_15 (e : Evidence) :
    review check_21a7bf31c675_15 e = .matched ↔ confirmed check_21a7bf31c675_15 e :=
  matched_iff check_21a7bf31c675_15 e
example : tests check_21a7bf31c675_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十八条（节选）　本省编印、出版的中小学教学用地图和附有地图的教材、教学资料，由省教育行政主管部门会同省测绘行政主管部门审定。
会同机构与办理环节
-/
def check_21a7bf31c675_38 : Rule :=
  ⟨"本省编印、出版的中小学教学用地图和附有地图的教材、教学资料，由省教育行政主管部门", "省测绘行政主管部门", "审定", false⟩
theorem rule_21a7bf31c675_38 (e : Evidence) :
    review check_21a7bf31c675_38 e = .matched ↔ confirmed check_21a7bf31c675_38 e :=
  matched_iff check_21a7bf31c675_38 e
example : tests check_21a7bf31c675_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十三条（节选）　具体办法由省卫生健康主管部门会同省财政部门制定。
会同机构与办理环节
-/
def check_cb302f924219_23 : Rule :=
  ⟨"具体办法由省卫生健康主管部门", "省财政部门", "制定", false⟩
theorem rule_cb302f924219_23 (e : Evidence) :
    review check_cb302f924219_23 e = .matched ↔ confirmed check_cb302f924219_23 e :=
  matched_iff check_cb302f924219_23 e
example : tests check_cb302f924219_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门会同有关部门负责本行政区域内盐湖资源保护、勘查、开采、矿区生态修复的管理和监督工作。
会同机构与办理环节
-/
def check_39a728ffefc6_10 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "有关部门", "负责本行政区域内盐湖资源保护、勘查、开采、矿区生态修复的管理和监督工作", false⟩
theorem rule_39a728ffefc6_10 (e : Evidence) :
    review check_39a728ffefc6_10 e = .matched ↔ confirmed check_39a728ffefc6_10 e :=
  matched_iff check_39a728ffefc6_10 e
example : tests check_39a728ffefc6_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
