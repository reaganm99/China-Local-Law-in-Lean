import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十三条（节选）　从事餐饮、美容美发、洗浴、洗车、汽车修理、加油站等经营活动的排水户，应当按照相关技术规范的要求建设隔油池或者毛发收集池等预处理设施，
明列依据与办理记录核对
-/
def check_0ecadfda04d0_43 : Rule :=
  ⟨"从事餐饮、美容美发、洗浴、洗车、汽车修理、加油站等经营活动的排水户，", .duty, .requirement, "按照相关技术规范的要求", "建设隔油池或者毛发收集池等预处理设施"⟩
theorem rule_0ecadfda04d0_43 (e : Evidence) :
    review check_0ecadfda04d0_43 e = .matched ↔ confirmed check_0ecadfda04d0_43 e :=
  matched_iff check_0ecadfda04d0_43 e
example : tests check_0ecadfda04d0_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第八条（节选）　工会、共青团、妇联等组织，按照各自职责做好文明行为促进相关工作。
明列依据与办理记录核对
-/
def check_043e2d3e4340_8 : Rule :=
  ⟨"工会、共青团、妇联等组织，", .record, .division, "按照各自职责", "做好文明行为促进相关工作"⟩
theorem rule_043e2d3e4340_8 (e : Evidence) :
    review check_043e2d3e4340_8 e = .matched ↔ confirmed check_043e2d3e4340_8 e :=
  matched_iff check_043e2d3e4340_8 e
example : tests check_043e2d3e4340_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十五条（节选）　林地有偿使用收费标准按照有关规定执行；
明列依据与办理记录核对
-/
def check_ccb04b3dc651_15 : Rule :=
  ⟨"林地有偿使用收费标准", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_ccb04b3dc651_15 (e : Evidence) :
    review check_ccb04b3dc651_15 e = .matched ↔ confirmed check_ccb04b3dc651_15 e :=
  matched_iff check_ccb04b3dc651_15 e
example : tests check_ccb04b3dc651_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十九条（节选）　中外合作办学的，按照《中华人民共和国中外合作办学条例》规定办理。
明列依据与办理记录核对
-/
def check_a3f4c0a03ef0_39 : Rule :=
  ⟨"中外合作办学的，", .record, .rule, "按照《中华人民共和国中外合作办学条例》规定", "办理"⟩
theorem rule_a3f4c0a03ef0_39 (e : Evidence) :
    review check_a3f4c0a03ef0_39 e = .matched ↔ confirmed check_a3f4c0a03ef0_39 e :=
  matched_iff check_a3f4c0a03ef0_39 e
example : tests check_a3f4c0a03ef0_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十八条（节选）　各级河长及河长制成员单位按照法律法规及相关规定履行河道管理职责。
明列依据与办理记录核对
-/
def check_1730cf77969b_18 : Rule :=
  ⟨"各级河长及河长制成员单位", .record, .rule, "按照法律法规及相关规定", "履行河道管理职责"⟩
theorem rule_1730cf77969b_18 (e : Evidence) :
    review check_1730cf77969b_18 e = .matched ↔ confirmed check_1730cf77969b_18 e :=
  matched_iff check_1730cf77969b_18 e
example : tests check_1730cf77969b_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十五条（节选）　开发建设单位在物业交付使用前，应当按照当地上一年度建设部门核准的物业建筑安装工程每平方米造价2％的标准，向市、县（市）物业行政主管部门交纳物业维修保证金，
明列依据与办理记录核对
-/
def check_eb7a7c354e0f_45 : Rule :=
  ⟨"开发建设单位在物业交付使用前，", .duty, .standard, "按照当地上一年度建设部门核准的物业建筑安装工程每平方米造价2％的标准", "向市、县（市）物业行政主管部门交纳物业维修保证金"⟩
theorem rule_eb7a7c354e0f_45 (e : Evidence) :
    review check_eb7a7c354e0f_45 e = .matched ↔ confirmed check_eb7a7c354e0f_45 e :=
  matched_iff check_eb7a7c354e0f_45 e
example : tests check_eb7a7c354e0f_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十九条（节选）　企业采用新技术开发生产新产品的，按照国家、省、市的有关规定享受政策扶持和资金资助。
明列依据与办理记录核对
-/
def check_86bf61c1e355_39 : Rule :=
  ⟨"企业采用新技术开发生产新产品的，", .record, .rule, "按照国家、省、市的有关规定", "享受政策扶持和资金资助"⟩
theorem rule_86bf61c1e355_39 (e : Evidence) :
    review check_86bf61c1e355_39 e = .matched ↔ confirmed check_86bf61c1e355_39 e :=
  matched_iff check_86bf61c1e355_39 e
example : tests check_86bf61c1e355_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十一条（节选）　绿化建设资金的来源、管理和使用，按《吉林省绿化条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_97a3e3e7b107_21 : Rule :=
  ⟨"绿化建设资金的来源、管理和使用，", .record, .rule, "按《吉林省绿化条例》的有关规定", "执行"⟩
theorem rule_97a3e3e7b107_21 (e : Evidence) :
    review check_97a3e3e7b107_21 e = .matched ↔ confirmed check_97a3e3e7b107_21 e :=
  matched_iff check_97a3e3e7b107_21 e
example : tests check_97a3e3e7b107_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
