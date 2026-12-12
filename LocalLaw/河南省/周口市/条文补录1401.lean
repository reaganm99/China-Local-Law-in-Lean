import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十五条（节选）　公园内设置游乐设施应当符合国家、省和本市有关技术、安全标准和规定。
规定要求核对
-/
def check_e469d20e0ef2_15 : Rule := ⟨.provisions, "公园内设置游乐设施", "符合", "国家、省和本市有关技术、安全标准和规定", []⟩
theorem rule_e469d20e0ef2_15 (e : Evidence) :
    review check_e469d20e0ef2_15 e = .unmet ↔ gap check_e469d20e0ef2_15 e :=
  gap_iff check_e469d20e0ef2_15 e
example : tests check_e469d20e0ef2_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十六条（节选）　公园内设置水、电、气、暖、通信等管线和其他市政设施，应当符合安全规范要求，
规定要求核对
-/
def check_e469d20e0ef2_16 : Rule := ⟨.provisions, "公园内设置水、电、气、暖、通信等管线和其他市政设施，", "符合", "安全规范要求", []⟩
theorem rule_e469d20e0ef2_16 (e : Evidence) :
    review check_e469d20e0ef2_16 e = .unmet ↔ gap check_e469d20e0ef2_16 e :=
  gap_iff check_e469d20e0ef2_16 e
example : tests check_e469d20e0ef2_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第二十八条（节选）　在公园内演奏、歌咏、甩鞭、打陀螺、健步走、跳广场舞等，应当遵守相关管理规定，
规定要求核对
-/
def check_e469d20e0ef2_28 : Rule := ⟨.provisions, "在公园内演奏、歌咏、甩鞭、打陀螺、健步走、跳广场舞等，", "遵守", "相关管理规定", []⟩
theorem rule_e469d20e0ef2_28 (e : Evidence) :
    review check_e469d20e0ef2_28 e = .unmet ↔ gap check_e469d20e0ef2_28 e :=
  gap_iff check_e469d20e0ef2_28 e
example : tests check_e469d20e0ef2_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十五条（节选）　城市绿地建设工程的设计，应当遵循国家有关城市绿化设计规范和技术标准，
标准规范核对
-/
def check_c638dae2c9b7_15 : Rule := ⟨.technical, "城市绿地建设工程的设计，", "遵循", "国家有关城市绿化设计规范和技术标准", []⟩
theorem rule_c638dae2c9b7_15 (e : Evidence) :
    review check_c638dae2c9b7_15 e = .unmet ↔ gap check_c638dae2c9b7_15 e :=
  gap_iff check_c638dae2c9b7_15 e
example : tests check_c638dae2c9b7_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十五条（节选）　生产、销售和使用的船舶，应当符合国家和本省大气污染物排放标准。
标准规范核对
-/
def check_d287388a737c_25 : Rule := ⟨.technical, "生产、销售和使用的船舶，", "符合", "国家和本省大气污染物排放标准", []⟩
theorem rule_d287388a737c_25 (e : Evidence) :
    review check_d287388a737c_25 e = .unmet ↔ gap check_d287388a737c_25 e :=
  gap_iff check_d287388a737c_25 e
example : tests check_d287388a737c_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三条（节选）　淮阳龙湖保护应当坚持生态优先、全面保护、科学规划、合理利用、绿色发展的原则，
并列原则核对
-/
def check_9205a9b4e796_3 : Rule := ⟨.principles, "淮阳龙湖保护", "坚持", "生态优先", ["全面保护", "科学规划", "合理利用", "绿色发展"]⟩
theorem rule_9205a9b4e796_3 (e : Evidence) :
    review check_9205a9b4e796_3 e = .unmet ↔ gap check_9205a9b4e796_3 e :=
  gap_iff check_9205a9b4e796_3 e
example : tests check_9205a9b4e796_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十六条（节选）　进入淮阳龙湖保护区的车辆和船舶，应当遵守淮阳龙湖管理机构相关规定，
规定要求核对
-/
def check_9205a9b4e796_36 : Rule := ⟨.provisions, "进入淮阳龙湖保护区的车辆和船舶，", "遵守", "淮阳龙湖管理机构相关规定", []⟩
theorem rule_9205a9b4e796_36 (e : Evidence) :
    review check_9205a9b4e796_36 e = .unmet ↔ gap check_9205a9b4e796_36 e :=
  gap_iff check_9205a9b4e796_36 e
example : tests check_9205a9b4e796_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四条（节选）　港口和航道发展应当坚持科学规划、绿色环保、安全畅通、高效便民的原则。
并列原则核对
-/
def check_d8893af754f2_4 : Rule := ⟨.principles, "港口和航道发展", "坚持", "科学规划", ["绿色环保", "安全畅通", "高效便民"]⟩
theorem rule_d8893af754f2_4 (e : Evidence) :
    review check_d8893af754f2_4 e = .unmet ↔ gap check_d8893af754f2_4 e :=
  gap_iff check_d8893af754f2_4 e
example : tests check_d8893af754f2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十二条（节选）　港口和航道建设应当符合港口和航道相关规划，
规划方案核对
-/
def check_d8893af754f2_12 : Rule := ⟨.planning, "港口和航道建设", "符合", "港口和航道相关规划", []⟩
theorem rule_d8893af754f2_12 (e : Evidence) :
    review check_d8893af754f2_12 e = .unmet ↔ gap check_d8893af754f2_12 e :=
  gap_iff check_d8893af754f2_12 e
example : tests check_d8893af754f2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十四条（节选）　港口岸线的使用应当符合港口规划，
规划方案核对
-/
def check_d8893af754f2_14 : Rule := ⟨.planning, "港口岸线的使用", "符合", "港口规划", []⟩
theorem rule_d8893af754f2_14 (e : Evidence) :
    review check_d8893af754f2_14 e = .unmet ↔ gap check_d8893af754f2_14 e :=
  gap_iff check_d8893af754f2_14 e
example : tests check_d8893af754f2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第十条（节选）　电梯的选型配置以及电梯机房、井道、底坑、通道等工程的设计与施工，应当符合国家、省有关规定和标准，
标准规范核对
-/
def check_088736a29cc9_10 : Rule := ⟨.technical, "电梯的选型配置以及电梯机房、井道、底坑、通道等工程的设计与施工，", "符合", "国家、省有关规定和标准", []⟩
theorem rule_088736a29cc9_10 (e : Evidence) :
    review check_088736a29cc9_10 e = .unmet ↔ gap check_088736a29cc9_10 e :=
  gap_iff check_088736a29cc9_10 e
example : tests check_088736a29cc9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第十三条（节选）　既有多层住宅加装电梯应当遵循保障安全、政府引导、业主自愿的原则，
并列原则核对
-/
def check_088736a29cc9_13 : Rule := ⟨.principles, "既有多层住宅加装电梯", "遵循", "保障安全", ["政府引导", "业主自愿"]⟩
theorem rule_088736a29cc9_13 (e : Evidence) :
    review check_088736a29cc9_13 e = .unmet ↔ gap check_088736a29cc9_13 e :=
  gap_iff check_088736a29cc9_13 e
example : tests check_088736a29cc9_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三条（节选）　贾鲁河保护应当坚持统筹规划、绿色发展、系统治理、协同推进的原则。
并列原则核对
-/
def check_d6b620e80e3c_3 : Rule := ⟨.principles, "贾鲁河保护", "坚持", "统筹规划", ["绿色发展", "系统治理", "协同推进"]⟩
theorem rule_d6b620e80e3c_3 (e : Evidence) :
    review check_d6b620e80e3c_3 e = .unmet ↔ gap check_d6b620e80e3c_3 e :=
  gap_iff check_d6b620e80e3c_3 e
example : tests check_d6b620e80e3c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十四条（节选）　农高区总体发展规划应当符合市国土空间规划，
规划方案核对
-/
def check_35dabc10bc83_14 : Rule := ⟨.planning, "农高区总体发展规划", "符合", "市国土空间规划", []⟩
theorem rule_35dabc10bc83_14 (e : Evidence) :
    review check_35dabc10bc83_14 e = .unmet ↔ gap check_35dabc10bc83_14 e :=
  gap_iff check_35dabc10bc83_14 e
example : tests check_35dabc10bc83_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十七条（节选）　农高区范围内新建、扩建、改建各类建筑物、构筑物以及各类建设工程，应当符合国土空间规划，
规划方案核对
-/
def check_35dabc10bc83_17 : Rule := ⟨.planning, "农高区范围内新建、扩建、改建各类建筑物、构筑物以及各类建设工程，", "符合", "国土空间规划", []⟩
theorem rule_35dabc10bc83_17 (e : Evidence) :
    review check_35dabc10bc83_17 e = .unmet ↔ gap check_35dabc10bc83_17 e :=
  gap_iff check_35dabc10bc83_17 e
example : tests check_35dabc10bc83_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
