import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十一条（节选）　乡村景区根据需要建设旅游厕所，旅游厕所管理应当符合景区管理标准。
标准规范核对
-/
def check_863980df5f08_21 : Rule := ⟨.technical, "乡村景区根据需要建设旅游厕所，旅游厕所管理", "符合", "景区管理标准", []⟩
theorem rule_863980df5f08_21 (e : Evidence) :
    review check_863980df5f08_21 e = .unmet ↔ gap check_863980df5f08_21 e :=
  gap_iff check_863980df5f08_21 e
example : tests check_863980df5f08_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十一条（节选）　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律、法规规定和技术规范要求。
规定要求核对
-/
def check_863980df5f08_31 : Rule := ⟨.provisions, "户外广告设施、招牌、标牌的设置以及语言文字的使用，", "符合", "有关法律、法规规定和技术规范要求", []⟩
theorem rule_863980df5f08_31 (e : Evidence) :
    review check_863980df5f08_31 e = .unmet ↔ gap check_863980df5f08_31 e :=
  gap_iff check_863980df5f08_31 e
example : tests check_863980df5f08_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第八条（节选）　国土绿化规划应当符合国土空间规划，
规划方案核对
-/
def check_ed712c418b8c_8 : Rule := ⟨.planning, "国土绿化规划", "符合", "国土空间规划", []⟩
theorem rule_ed712c418b8c_8 (e : Evidence) :
    review check_ed712c418b8c_8 e = .unmet ↔ gap check_ed712c418b8c_8 e :=
  gap_iff check_ed712c418b8c_8 e
example : tests check_ed712c418b8c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十五条（节选）　生活垃圾处置应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_7b42560fa6aa_25 : Rule := ⟨.principles, "生活垃圾处置", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_7b42560fa6aa_25 (e : Evidence) :
    review check_7b42560fa6aa_25 e = .unmet ↔ gap check_7b42560fa6aa_25 e :=
  gap_iff check_7b42560fa6aa_25 e
example : tests check_7b42560fa6aa_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十六条（节选）　支持志愿服务组织依法跨行政区域开展志愿服务，在其他行政区域开展志愿服务活动时应当遵守国家和当地的相关规定。
规定要求核对
-/
def check_17ad3fe628fc_36 : Rule := ⟨.provisions, "支持志愿服务组织依法跨行政区域开展志愿服务，在其他行政区域开展志愿服务活动时", "遵守", "国家和当地的相关规定", []⟩
theorem rule_17ad3fe628fc_36 (e : Evidence) :
    review check_17ad3fe628fc_36 e = .unmet ↔ gap check_17ad3fe628fc_36 e :=
  gap_iff check_17ad3fe628fc_36 e
example : tests check_17ad3fe628fc_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三条（节选）　快递业发展应当遵循市场主导、保障安全、创新驱动、协同发展的原则，
并列原则核对
-/
def check_f974640b952f_3 : Rule := ⟨.principles, "快递业发展", "遵循", "市场主导", ["保障安全", "创新驱动", "协同发展"]⟩
theorem rule_f974640b952f_3 (e : Evidence) :
    review check_f974640b952f_3 e = .unmet ↔ gap check_f974640b952f_3 e :=
  gap_iff check_f974640b952f_3 e
example : tests check_f974640b952f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十三条（节选）　快递包装应当符合强制性国家标准。
标准规范核对
-/
def check_f974640b952f_33 : Rule := ⟨.technical, "快递包装", "符合", "强制性国家标准", []⟩
theorem rule_f974640b952f_33 (e : Evidence) :
    review check_f974640b952f_33 e = .unmet ↔ gap check_f974640b952f_33 e :=
  gap_iff check_f974640b952f_33 e
example : tests check_f974640b952f_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第三条（节选）　教育设施的规划建设管理应当遵循政府主导、规划引领、合理布局、优先保障、统筹建设、均衡发展的原则。
并列原则核对
-/
def check_e347f538f52d_3 : Rule := ⟨.principles, "教育设施的规划建设管理", "遵循", "政府主导", ["规划引领", "合理布局", "优先保障", "统筹建设", "均衡发展"]⟩
theorem rule_e347f538f52d_3 (e : Evidence) :
    review check_e347f538f52d_3 e = .unmet ↔ gap check_e347f538f52d_3 e :=
  gap_iff check_e347f538f52d_3 e
example : tests check_e347f538f52d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十条（节选）　教育设施建设应当符合规划要求，
规划方案核对
-/
def check_e347f538f52d_10 : Rule := ⟨.planning, "教育设施建设", "符合", "规划要求", []⟩
theorem rule_e347f538f52d_10 (e : Evidence) :
    review check_e347f538f52d_10 e = .unmet ↔ gap check_e347f538f52d_10 e :=
  gap_iff check_e347f538f52d_10 e
example : tests check_e347f538f52d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十五条（节选）　急救中心院前医疗急救指挥信息系统的建设，必须符合国家有关院前医疗急救指挥信息系统建设的标准和要求，
规定要求核对
-/
def check_47fff0524dc5_15 : Rule := ⟨.provisions, "急救中心院前医疗急救指挥信息系统的建设，", "符合", "国家有关院前医疗急救指挥信息系统建设的标准和要求", []⟩
theorem rule_47fff0524dc5_15 (e : Evidence) :
    review check_47fff0524dc5_15 e = .unmet ↔ gap check_47fff0524dc5_15 e :=
  gap_iff check_47fff0524dc5_15 e
example : tests check_47fff0524dc5_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十一条（节选）　急救中心、急救站（点）的设置应当符合医疗机构基本标准和医疗机构设置规划。
规划方案核对
-/
def check_47fff0524dc5_21 : Rule := ⟨.planning, "急救中心、急救站（点）的设置", "符合", "医疗机构基本标准和医疗机构设置规划", []⟩
theorem rule_47fff0524dc5_21 (e : Evidence) :
    review check_47fff0524dc5_21 e = .unmet ↔ gap check_47fff0524dc5_21 e :=
  gap_iff check_47fff0524dc5_21 e
example : tests check_47fff0524dc5_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十二条（节选）　单位和个人开展社会医疗急救培训活动，应当执行统一的培训大纲和教学、考核标准。
标准规范核对
-/
def check_47fff0524dc5_42 : Rule := ⟨.technical, "单位和个人开展社会医疗急救培训活动，", "执行", "统一的培训大纲和教学、考核标准", []⟩
theorem rule_47fff0524dc5_42 (e : Evidence) :
    review check_47fff0524dc5_42 e = .unmet ↔ gap check_47fff0524dc5_42 e :=
  gap_iff check_47fff0524dc5_42 e
example : tests check_47fff0524dc5_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
