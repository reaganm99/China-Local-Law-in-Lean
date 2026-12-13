import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第三条（节选）　结建地下空间，是指结合地表建（构）筑物一并开发建设的空间。
术语与末尾属类同一对象核对
-/
def check_6af9e89ced0c_3 : Rule :=
  ⟨"结建地下空间", "结合地表建（构）筑物一并开发建设", "空间", none⟩
theorem rule_6af9e89ced0c_3 (e : Evidence) :
    positive (review check_6af9e89ced0c_3 e) ↔ confirmed check_6af9e89ced0c_3 e :=
  positive_iff check_6af9e89ced0c_3 e
example : tests check_6af9e89ced0c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第三十四条（节选）　（一）城市公共交通，是指由城市大、中、小型公共汽车、电车、轨道交通、出租汽车等交通方式组成的公共客运交通系统；
分项释义同一对象核对
-/
def check_77ce5fab741e_34 : Rule :=
  ⟨"城市公共交通", "由城市大、中、小型公共汽车、电车、轨道交通、出租汽车等交通方式组成", "公共客运交通系统", none⟩
theorem rule_77ce5fab741e_34 (e : Evidence) :
    positive (review check_77ce5fab741e_34 e) ↔ confirmed check_77ce5fab741e_34 e :=
  positive_iff check_77ce5fab741e_34 e
example : tests check_77ce5fab741e_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨等采用专用轨道导向运行的公共客运系统。
术语与末尾属类同一对象核对
-/
def check_eb030e4753ed_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨等采用专用轨道导向运行", "公共客运系统", none⟩
theorem rule_eb030e4753ed_3 (e : Evidence) :
    positive (review check_eb030e4753ed_3 e) ↔ confirmed check_eb030e4753ed_3 e :=
  positive_iff check_eb030e4753ed_3 e
example : tests check_eb030e4753ed_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第四十三条（节选）　（一）大型公共建筑，是指单体建筑面积在2万平方米以上的公共建筑；
分项释义同一对象核对
-/
def check_83ead596ad44_43 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积在2万平方米以上", "公共建筑", none⟩
theorem rule_83ead596ad44_43 (e : Evidence) :
    positive (review check_83ead596ad44_43 e) ↔ confirmed check_83ead596ad44_43 e :=
  positive_iff check_83ead596ad44_43 e
example : tests check_83ead596ad44_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第四十八条（节选）　（三）燃气输配干管，是指从燃气气源地或者输配场站向城市供气区域管网输送燃气的主干管道，以及城市供气区域的环状配气干管；
分项释义同一对象核对
-/
def check_2daf069caf0e_48 : Rule :=
  ⟨"燃气输配干管", "从燃气气源地或者输配场站向城市供气区域管网输送燃气的主干管道，以及城市供气区域", "环状配气干管", none⟩
theorem rule_2daf069caf0e_48 (e : Evidence) :
    positive (review check_2daf069caf0e_48 e) ↔ confirmed check_2daf069caf0e_48 e :=
  positive_iff check_2daf069caf0e_48 e
example : tests check_2daf069caf0e_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第六十二条（节选）　（五）重型载货汽车，是指总质量为12吨及以上的普通货运车辆；
分项释义同一对象核对
-/
def check_ff29260a9f8b_62 : Rule :=
  ⟨"重型载货汽车", "总质量为12吨及以上", "普通货运车辆", none⟩
theorem rule_ff29260a9f8b_62 (e : Evidence) :
    positive (review check_ff29260a9f8b_62 e) ↔ confirmed check_ff29260a9f8b_62 e :=
  positive_iff check_ff29260a9f8b_62 e
example : tests check_ff29260a9f8b_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三十五条（节选）　（二）乡镇自用船舶，是指农民或者居住于乡镇、街道的其他人员用于农业生产、日常生活的非营业性运输船舶。
分项释义同一对象核对
-/
def check_97601d8be6a2_35 : Rule :=
  ⟨"乡镇自用船舶", "农民或者居住于乡镇、街道的其他人员用于农业生产、日常生活", "非营业性运输船舶", none⟩
theorem rule_97601d8be6a2_35 (e : Evidence) :
    positive (review check_97601d8be6a2_35 e) ↔ confirmed check_97601d8be6a2_35 e :=
  positive_iff check_97601d8be6a2_35 e
example : tests check_97601d8be6a2_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
