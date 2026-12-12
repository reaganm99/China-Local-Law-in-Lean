import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第八条（节选）　各级人民政府应当对在农业技术推广工作中，符合下列条件之一的单位和个人给予表彰奖励：（一）推广科技成果，促进农业发展，取得显著成绩的；（二）引用农业新技术，取得较高经济效益和社会效益的；（三）农业技术推广管理工作成绩显著的；（四）普及农业科技知识，培养技术推广人才，提高农业劳动者技能，成绩显著的。
列举条件择一核对
-/
def check_d819d76c342a_8 : Rule := ⟨"各级人民政府应当对在农业技术推广工作中，符合", "下列条件之一的单位和个人给予表彰奖励",
    "推广科技成果，促进农业发展，取得显著成绩的", "引用农业新技术，取得较高经济效益和社会效益的", ["农业技术推广管理工作成绩显著的", "普及农业科技知识，培养技术推广人才，提高农业劳动者技能，成绩显著的"], none⟩
theorem rule_d819d76c342a_8 (e : Evidence) :
    review check_d819d76c342a_8 e = .triggered ↔ hit check_d819d76c342a_8 e :=
  hit_iff check_d819d76c342a_8 e
example : tests check_d819d76c342a_8 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十五条（节选）　建造年限在三十年以上，具备下列条件之一的建筑，可以确定为本市历史建筑：（一）建筑类型、建筑样式、施工工艺和工程技术具有特色或者研究价值；（二）反映本市地域建筑特点或者政治、经济、历史文化特点；（三）著名建筑师设计的建筑；（四）著名人物的故居、旧居和纪念地或具有某一历史时期特征的代表性建筑；（五）在本市各行业发展史上具有代表性的建（构）筑物；（六）其他具有历史文化价值的建（构）筑物。
列举条件择一核对
-/
def check_7677cf8e5ebb_15 : Rule := ⟨"建造年限在三十年以上，具备", "下列条件之一的建筑，可以确定为本市历史建筑",
    "建筑类型、建筑样式、施工工艺和工程技术具有特色或者研究价值", "反映本市地域建筑特点或者政治、经济、历史文化特点", ["著名建筑师设计的建筑", "著名人物的故居、旧居和纪念地或具有某一历史时期特征的代表性建筑", "在本市各行业发展史上具有代表性的建（构）筑物", "其他具有历史文化价值的建（构）筑物"], some "其他具有历史文化价值的建（构）筑物"⟩
theorem rule_7677cf8e5ebb_15 (e : Evidence) :
    review check_7677cf8e5ebb_15 e = .triggered ↔ hit check_7677cf8e5ebb_15 e :=
  hit_iff check_7677cf8e5ebb_15 e
example : tests check_7677cf8e5ebb_15 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
