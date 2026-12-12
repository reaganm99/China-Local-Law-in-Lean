import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六十二条（节选）　在符合土地利用总体规划前提下，县（市、区）人民政府可以依法通过村土地利用规划调整优化村庄用地布局，有效利用农村零星分散的存量建设用地。
依法许可事项核对
-/
def check_e980e999d395_62 : Rule := ⟨"在符合土地利用总体规划前提下，", "县（市、区）人民政府", .permission, "通过村土地利用规划调整优化村庄用地布局，有效利用农村零星分散的存量建设用地"⟩
theorem rule_e980e999d395_62 (e : Evidence) :
    review check_e980e999d395_62 e = .confirmed ↔ verified check_e980e999d395_62 e :=
  verified_iff check_e980e999d395_62 e
example : tests check_e980e999d395_62 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十六条（节选）　国家机关、人民团体、企业事业单位和社会组织（以下简称改革主体）的负责人和工作人员应当依法履职，积极推进本地区本单位的改革工作。
依法履行事项核对
-/
def check_48e33b1633c8_16 : Rule := ⟨"", "国家机关、人民团体、企业事业单位和社会组织（以下简称改革主体）的负责人和工作人员", .duty, "履职，积极推进本地区本单位的改革工作"⟩
theorem rule_48e33b1633c8_16 (e : Evidence) :
    review check_48e33b1633c8_16 e = .confirmed ↔ verified check_48e33b1633c8_16 e :=
  verified_iff check_48e33b1633c8_16 e
example : tests check_48e33b1633c8_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十八条（节选）　政府主办或者其他组织利用国有资产举办的供养服务机构，由县级人民政府事业单位登记管理机构依法办理事业单位法人登记。
依法办理主体核对
-/
def check_d1ef06c1e5ea_28 : Rule := ⟨"政府主办或者其他组织利用国有资产举办的供养服务机构，", "县级人民政府事业单位登记管理机构", .assigned, "办理事业单位法人登记"⟩
theorem rule_d1ef06c1e5ea_28 (e : Evidence) :
    review check_d1ef06c1e5ea_28 e = .confirmed ↔ verified check_d1ef06c1e5ea_28 e :=
  verified_iff check_d1ef06c1e5ea_28 e
example : tests check_d1ef06c1e5ea_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十五条（节选）　选举结果由选举委员会依法确定是否有效，并予以宣布。
依法办理主体核对
-/
def check_1baae04b3e56_45 : Rule := ⟨"选举结果", "选举委员会", .assigned, "确定是否有效，并予以宣布"⟩
theorem rule_1baae04b3e56_45 (e : Evidence) :
    review check_1baae04b3e56_45 e = .confirmed ↔ verified check_1baae04b3e56_45 e :=
  verified_iff check_1baae04b3e56_45 e
example : tests check_1baae04b3e56_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十六条（节选）　拒不整改的，由登记管理机关依法吊销其登记证书；
依法办理主体核对
-/
def check_eb60720ae008_56 : Rule := ⟨"拒不整改的，", "登记管理机关", .assigned, "吊销其登记证书"⟩
theorem rule_eb60720ae008_56 (e : Evidence) :
    review check_eb60720ae008_56 e = .confirmed ↔ verified check_eb60720ae008_56 e :=
  verified_iff check_eb60720ae008_56 e
example : tests check_eb60720ae008_56 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十条（节选）　拒不恢复植被和林业生产条件，或者恢复植被和林业生产条件不符合国家有关规定的，由县级以上人民政府林业主管部门依法组织代为履行，代为履行所需费用由违法者承担。
依法办理主体核对
-/
def check_e2a8a2e390c8_30 : Rule := ⟨"拒不恢复植被和林业生产条件，或者恢复植被和林业生产条件不符合国家有关规定的，", "县级以上人民政府林业主管部门", .assigned, "组织代为履行，代为履行所需费用由违法者承担"⟩
theorem rule_e2a8a2e390c8_30 (e : Evidence) :
    review check_e2a8a2e390c8_30 e = .confirmed ↔ verified check_e2a8a2e390c8_30 e :=
  verified_iff check_e2a8a2e390c8_30 e
example : tests check_e2a8a2e390c8_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十八条（节选）　已经建成的排污口和建设项目，由县级以上人民政府依法责令拆除或者关闭。
依法办理主体核对
-/
def check_c678db679fa1_38 : Rule := ⟨"已经建成的排污口和建设项目，", "县级以上人民政府", .assigned, "责令拆除或者关闭"⟩
theorem rule_c678db679fa1_38 (e : Evidence) :
    review check_c678db679fa1_38 e = .confirmed ↔ verified check_c678db679fa1_38 e :=
  verified_iff check_c678db679fa1_38 e
example : tests check_c678db679fa1_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十七条（节选）　故意侵害他人知识产权，情节严重的，被侵权人有权依法请求相应的惩罚性赔偿。
依法行权事项核对
-/
def check_770b46c47394_57 : Rule := ⟨"故意侵害他人知识产权，情节严重的，", "被侵权人", .right, "请求相应的惩罚性赔偿"⟩
theorem rule_770b46c47394_57 (e : Evidence) :
    review check_770b46c47394_57 e = .confirmed ↔ verified check_770b46c47394_57 e :=
  verified_iff check_770b46c47394_57 e
example : tests check_770b46c47394_57 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第四十六条（节选）　无照、无证从事道路运输有关经营活动的，由市场监督管理部门、运管机构及其他许可审批部门依法查处。
依法办理主体核对
-/
def check_6c94a8a8a5c2_46 : Rule := ⟨"无照、无证从事道路运输有关经营活动的，", "市场监督管理部门、运管机构及其他许可审批部门", .assigned, "查处"⟩
theorem rule_6c94a8a8a5c2_46 (e : Evidence) :
    review check_6c94a8a8a5c2_46 e = .confirmed ↔ verified check_6c94a8a8a5c2_46 e :=
  verified_iff check_6c94a8a8a5c2_46 e
example : tests check_6c94a8a8a5c2_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
