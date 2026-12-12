import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第二十四条（节选）　重建的公共体育场地设施，应当符合规划要求，
规划方案核对
-/
def check_3d0e9796345c_24 : Rule := ⟨.planning, "重建的公共体育场地设施，", "符合", "规划要求", []⟩
theorem rule_3d0e9796345c_24 (e : Evidence) :
    review check_3d0e9796345c_24 e = .unmet ↔ gap check_3d0e9796345c_24 e :=
  gap_iff check_3d0e9796345c_24 e
example : tests check_3d0e9796345c_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十四条（节选）　新建住宅区应当符合国家无障碍设施工程建设标准；
标准规范核对
-/
def check_63739f6a5d7f_14 : Rule := ⟨.technical, "新建住宅区", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_63739f6a5d7f_14 (e : Evidence) :
    review check_63739f6a5d7f_14 e = .unmet ↔ gap check_63739f6a5d7f_14 e :=
  gap_iff check_63739f6a5d7f_14 e
example : tests check_63739f6a5d7f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十七条（节选）　未编制村庄规划的，还应当符合县（市、区）、乡（镇）国土空间规划。
规划方案核对
-/
def check_f22978287496_17 : Rule := ⟨.planning, "未编制村庄规划的，还", "符合", "县（市、区）、乡（镇）国土空间规划", []⟩
theorem rule_f22978287496_17 (e : Evidence) :
    review check_f22978287496_17 e = .unmet ↔ gap check_f22978287496_17 e :=
  gap_iff check_f22978287496_17 e
example : tests check_f22978287496_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十条（节选）　开发利用古堡，应当符合太行古堡群保护规划，
规划方案核对
-/
def check_ac4325271650_10 : Rule := ⟨.planning, "开发利用古堡，", "符合", "太行古堡群保护规划", []⟩
theorem rule_ac4325271650_10 (e : Evidence) :
    review check_ac4325271650_10 e = .unmet ↔ gap check_ac4325271650_10 e :=
  gap_iff check_ac4325271650_10 e
example : tests check_ac4325271650_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第四条（节选）　机动车停车管理应当坚持政府主导、科学规划、高效利用、共享共治的原则，
并列原则核对
-/
def check_75f9b2eea2da_4 : Rule := ⟨.principles, "机动车停车管理", "坚持", "政府主导", ["科学规划", "高效利用", "共享共治"]⟩
theorem rule_75f9b2eea2da_4 (e : Evidence) :
    review check_75f9b2eea2da_4 e = .unmet ↔ gap check_75f9b2eea2da_4 e :=
  gap_iff check_75f9b2eea2da_4 e
example : tests check_75f9b2eea2da_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十五条（节选）　村庄规划区范围内的建设活动，应当符合经批准的村庄规划，
规划方案核对
-/
def check_f1fafba5e8d3_15 : Rule := ⟨.planning, "村庄规划区范围内的建设活动，", "符合", "经批准的村庄规划", []⟩
theorem rule_f1fafba5e8d3_15 (e : Evidence) :
    review check_f1fafba5e8d3_15 e = .unmet ↔ gap check_f1fafba5e8d3_15 e :=
  gap_iff check_f1fafba5e8d3_15 e
example : tests check_f1fafba5e8d3_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十七条（节选）　新建公厕、户内厕所应当符合无害化卫生厕所标准。
标准规范核对
-/
def check_f1fafba5e8d3_27 : Rule := ⟨.technical, "新建公厕、户内厕所", "符合", "无害化卫生厕所标准", []⟩
theorem rule_f1fafba5e8d3_27 (e : Evidence) :
    review check_f1fafba5e8d3_27 e = .unmet ↔ gap check_f1fafba5e8d3_27 e :=
  gap_iff check_f1fafba5e8d3_27 e
example : tests check_f1fafba5e8d3_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十一条（节选）　利用其他建筑进行改造的民宿，其消防安全应当符合相应规范和标准。
标准规范核对
-/
def check_2f93ba61a67d_21 : Rule := ⟨.technical, "利用其他建筑进行改造的民宿，其消防安全", "符合", "相应规范和标准", []⟩
theorem rule_2f93ba61a67d_21 (e : Evidence) :
    review check_2f93ba61a67d_21 e = .unmet ↔ gap check_2f93ba61a67d_21 e :=
  gap_iff check_2f93ba61a67d_21 e
example : tests check_2f93ba61a67d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十七条（节选）　民宿经营者兼营食品销售和餐饮服务的，应当遵守食品安全相关法律、法规、规章以及食品安全相关标准的规定，
规定要求核对
-/
def check_2f93ba61a67d_27 : Rule := ⟨.provisions, "民宿经营者兼营食品销售和餐饮服务的，", "遵守", "食品安全相关法律、法规、规章以及食品安全相关标准的规定", []⟩
theorem rule_2f93ba61a67d_27 (e : Evidence) :
    review check_2f93ba61a67d_27 e = .unmet ↔ gap check_2f93ba61a67d_27 e :=
  gap_iff check_2f93ba61a67d_27 e
example : tests check_2f93ba61a67d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三条（节选）　沁河流域生态保护与修复应当坚持保护优先、量水而行、流域统筹、综合治理、损害担责的原则，
并列原则核对
-/
def check_597826c4111f_3 : Rule := ⟨.principles, "沁河流域生态保护与修复", "坚持", "保护优先", ["量水而行", "流域统筹", "综合治理", "损害担责"]⟩
theorem rule_597826c4111f_3 (e : Evidence) :
    review check_597826c4111f_3 e = .unmet ↔ gap check_597826c4111f_3 e :=
  gap_iff check_597826c4111f_3 e
example : tests check_597826c4111f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十七条（节选）　河湖保护范围内的水域和土地利用，应当符合有关法律、法规的规定，
规定要求核对
-/
def check_597826c4111f_37 : Rule := ⟨.provisions, "河湖保护范围内的水域和土地利用，", "符合", "有关法律、法规的规定", []⟩
theorem rule_597826c4111f_37 (e : Evidence) :
    review check_597826c4111f_37 e = .unmet ↔ gap check_597826c4111f_37 e :=
  gap_iff check_597826c4111f_37 e
example : tests check_597826c4111f_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第三条（节选）　湿地公园的保护和管理应当遵循保护优先、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_2b42f313ba9f_3 : Rule := ⟨.principles, "湿地公园的保护和管理", "遵循", "保护优先", ["系统治理", "科学修复", "合理利用"]⟩
theorem rule_2b42f313ba9f_3 (e : Evidence) :
    review check_2b42f313ba9f_3 e = .unmet ↔ gap check_2b42f313ba9f_3 e :=
  gap_iff check_2b42f313ba9f_3 e
example : tests check_2b42f313ba9f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第二十条（节选）　湿地公园内的建设项目，应当符合湿地公园总体规划要求，
规划方案核对
-/
def check_2b42f313ba9f_20 : Rule := ⟨.planning, "湿地公园内的建设项目，", "符合", "湿地公园总体规划要求", []⟩
theorem rule_2b42f313ba9f_20 (e : Evidence) :
    review check_2b42f313ba9f_20 e = .unmet ↔ gap check_2b42f313ba9f_20 e :=
  gap_iff check_2b42f313ba9f_20 e
example : tests check_2b42f313ba9f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十二条（节选）　业主、物业使用人、物业服务人、建设单位应当遵守有关法律、法规、规章、临时管理规约、管理规约的规定，
规定要求核对
-/
def check_c1de956f4ed7_42 : Rule := ⟨.provisions, "业主、物业使用人、物业服务人、建设单位", "遵守", "有关法律、法规、规章、临时管理规约、管理规约的规定", []⟩
theorem rule_c1de956f4ed7_42 (e : Evidence) :
    review check_c1de956f4ed7_42 e = .unmet ↔ gap check_c1de956f4ed7_42 e :=
  gap_iff check_c1de956f4ed7_42 e
example : tests check_c1de956f4ed7_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第四条（节选）　充电基础设施建设应当坚持科学布局、适度超前、创新融合、安全便捷的原则。
并列原则核对
-/
def check_9fda3f706ca9_4 : Rule := ⟨.principles, "充电基础设施建设", "坚持", "科学布局", ["适度超前", "创新融合", "安全便捷"]⟩
theorem rule_9fda3f706ca9_4 (e : Evidence) :
    review check_9fda3f706ca9_4 e = .unmet ↔ gap check_9fda3f706ca9_4 e :=
  gap_iff check_9fda3f706ca9_4 e
example : tests check_9fda3f706ca9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十一条（节选）　充电基础设施产品应当符合国家强制性标准，
标准规范核对
-/
def check_9fda3f706ca9_11 : Rule := ⟨.technical, "充电基础设施产品", "符合", "国家强制性标准", []⟩
theorem rule_9fda3f706ca9_11 (e : Evidence) :
    review check_9fda3f706ca9_11 e = .unmet ↔ gap check_9fda3f706ca9_11 e :=
  gap_iff check_9fda3f706ca9_11 e
example : tests check_9fda3f706ca9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十二条（节选）　地下停车场建设充电基础设施应当符合国家和省有关消防安全的要求。
规定要求核对
-/
def check_9fda3f706ca9_12 : Rule := ⟨.provisions, "地下停车场建设充电基础设施", "符合", "国家和省有关消防安全的要求", []⟩
theorem rule_9fda3f706ca9_12 (e : Evidence) :
    review check_9fda3f706ca9_12 e = .unmet ↔ gap check_9fda3f706ca9_12 e :=
  gap_iff check_9fda3f706ca9_12 e
example : tests check_9fda3f706ca9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第七条（节选）　电动车应当符合强制性国家标准。
标准规范核对
-/
def check_148d9875ddd9_7 : Rule := ⟨.technical, "电动车", "符合", "强制性国家标准", []⟩
theorem rule_148d9875ddd9_7 (e : Evidence) :
    review check_148d9875ddd9_7 e = .unmet ↔ gap check_148d9875ddd9_7 e :=
  gap_iff check_148d9875ddd9_7 e
example : tests check_148d9875ddd9_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十四条（节选）　电动车集中停放充电场所应当符合消防安全要求。
规定要求核对
-/
def check_148d9875ddd9_34 : Rule := ⟨.provisions, "电动车集中停放充电场所", "符合", "消防安全要求", []⟩
theorem rule_148d9875ddd9_34 (e : Evidence) :
    review check_148d9875ddd9_34 e = .unmet ↔ gap check_148d9875ddd9_34 e :=
  gap_iff check_148d9875ddd9_34 e
example : tests check_148d9875ddd9_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十六条（节选）　既有住宅加装电梯应当遵循业主自愿、政府支持、规范实施、保障安全的原则，
并列原则核对
-/
def check_902c95b2f951_16 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["政府支持", "规范实施", "保障安全"]⟩
theorem rule_902c95b2f951_16 (e : Evidence) :
    review check_902c95b2f951_16 e = .unmet ↔ gap check_902c95b2f951_16 e :=
  gap_iff check_902c95b2f951_16 e
example : tests check_902c95b2f951_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
