import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十六条（节选）　实施增殖放流应当符合有关法律、法规的规定。
规定要求核对
-/
def check_8ea69aa23dd1_16 : Rule := ⟨.provisions, "实施增殖放流", "符合", "有关法律、法规的规定", []⟩
theorem rule_8ea69aa23dd1_16 (e : Evidence) :
    review check_8ea69aa23dd1_16 e = .unmet ↔ gap check_8ea69aa23dd1_16 e :=
  gap_iff check_8ea69aa23dd1_16 e
example : tests check_8ea69aa23dd1_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十七条（节选）　在保护区内发展水产养殖应当符合国土空间规划、海洋生态环境保护和航道管理的要求。
规定要求核对
-/
def check_8ea69aa23dd1_17 : Rule := ⟨.provisions, "在保护区内发展水产养殖", "符合", "国土空间规划、海洋生态环境保护和航道管理的要求", []⟩
theorem rule_8ea69aa23dd1_17 (e : Evidence) :
    review check_8ea69aa23dd1_17 e = .unmet ↔ gap check_8ea69aa23dd1_17 e :=
  gap_iff check_8ea69aa23dd1_17 e
example : tests check_8ea69aa23dd1_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第七条（节选）　城市绿地系统专项规划应当符合国家和省有关城市绿化设计规范的要求，
规定要求核对
-/
def check_c4dc3e24eb88_7 : Rule := ⟨.provisions, "城市绿地系统专项规划", "符合", "国家和省有关城市绿化设计规范的要求", []⟩
theorem rule_c4dc3e24eb88_7 (e : Evidence) :
    review check_c4dc3e24eb88_7 e = .unmet ↔ gap check_c4dc3e24eb88_7 e :=
  gap_iff check_c4dc3e24eb88_7 e
example : tests check_c4dc3e24eb88_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十一条（节选）　网约车车辆应当符合市、县交通运输主管部门确定的具体标准，
标准规范核对
-/
def check_f6201bbfb285_11 : Rule := ⟨.technical, "网约车车辆", "符合", "市、县交通运输主管部门确定的具体标准", []⟩
theorem rule_f6201bbfb285_11 (e : Evidence) :
    review check_f6201bbfb285_11 e = .unmet ↔ gap check_f6201bbfb285_11 e :=
  gap_iff check_f6201bbfb285_11 e
example : tests check_f6201bbfb285_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第七条（节选）　户外广告和招牌设置应当遵循统一规划、合理布局、安全美观、节能环保的原则，
并列原则核对
-/
def check_ac2e5769b9c7_7 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "统一规划", ["合理布局", "安全美观", "节能环保"]⟩
theorem rule_ac2e5769b9c7_7 (e : Evidence) :
    review check_ac2e5769b9c7_7 e = .unmet ↔ gap check_ac2e5769b9c7_7 e :=
  gap_iff check_ac2e5769b9c7_7 e
example : tests check_ac2e5769b9c7_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第七条（节选）　风景区内的宗教团体、宗教院校、宗教活动场所应当遵守国家和省有关宗教事务管理的法律、法规和规章。
规定要求核对
-/
def check_c9b5e131215f_7 : Rule := ⟨.provisions, "风景区内的宗教团体、宗教院校、宗教活动场所", "遵守", "国家和省有关宗教事务管理的法律、法规和规章", []⟩
theorem rule_c9b5e131215f_7 (e : Evidence) :
    review check_c9b5e131215f_7 e = .unmet ↔ gap check_c9b5e131215f_7 e :=
  gap_iff check_c9b5e131215f_7 e
example : tests check_c9b5e131215f_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第三条（节选）　市、县（区）人民政府应当坚持规划引领、市场运作、属地管理、突出特色的原则，
并列原则核对
-/
def check_2c5f88ec1d8a_3 : Rule := ⟨.principles, "市、县（区）人民政府", "坚持", "规划引领", ["市场运作", "属地管理", "突出特色"]⟩
theorem rule_2c5f88ec1d8a_3 (e : Evidence) :
    review check_2c5f88ec1d8a_3 e = .unmet ↔ gap check_2c5f88ec1d8a_3 e :=
  gap_iff check_2c5f88ec1d8a_3 e
example : tests check_2c5f88ec1d8a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十二条（节选）　船舶污染物的排放应当符合法律、法规以及相关标准的要求。
规定要求核对
-/
def check_490b523c692c_12 : Rule := ⟨.provisions, "船舶污染物的排放", "符合", "法律、法规以及相关标准的要求", []⟩
theorem rule_490b523c692c_12 (e : Evidence) :
    review check_490b523c692c_12 e = .unmet ↔ gap check_490b523c692c_12 e :=
  gap_iff check_490b523c692c_12 e
example : tests check_490b523c692c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十八条（节选）　船舶在港口航行、作业时，排放的噪声应当符合国家船舶噪声级规定。
规定要求核对
-/
def check_490b523c692c_18 : Rule := ⟨.provisions, "船舶在港口航行、作业时，排放的噪声", "符合", "国家船舶噪声级规定", []⟩
theorem rule_490b523c692c_18 (e : Evidence) :
    review check_490b523c692c_18 e = .unmet ↔ gap check_490b523c692c_18 e :=
  gap_iff check_490b523c692c_18 e
example : tests check_490b523c692c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第三条（节选）　瓶装燃气运输与配送应当坚持安全第一、保障供应、方便用户、闭环管理的原则。
并列原则核对
-/
def check_d280b65c46e7_3 : Rule := ⟨.principles, "瓶装燃气运输与配送", "坚持", "安全第一", ["保障供应", "方便用户", "闭环管理"]⟩
theorem rule_d280b65c46e7_3 (e : Evidence) :
    review check_d280b65c46e7_3 e = .unmet ↔ gap check_d280b65c46e7_3 e :=
  gap_iff check_d280b65c46e7_3 e
example : tests check_d280b65c46e7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第七条（节选）　瓶装燃气运输应当符合危险货物运输管理相关法律、法规、规章的规定和技术规范、标准的要求。
规定要求核对
-/
def check_d280b65c46e7_7 : Rule := ⟨.provisions, "瓶装燃气运输", "符合", "危险货物运输管理相关法律、法规、规章的规定和技术规范、标准的要求", []⟩
theorem rule_d280b65c46e7_7 (e : Evidence) :
    review check_d280b65c46e7_7 e = .unmet ↔ gap check_d280b65c46e7_7 e :=
  gap_iff check_d280b65c46e7_7 e
example : tests check_d280b65c46e7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第十八条（节选）　瓶装燃气经营者应当遵循公平、合法和诚实信用的原则，
并列原则核对
-/
def check_d280b65c46e7_18 : Rule := ⟨.principles, "瓶装燃气经营者", "遵循", "公平", ["合法和诚实信用"]⟩
theorem rule_d280b65c46e7_18 (e : Evidence) :
    review check_d280b65c46e7_18 e = .unmet ↔ gap check_d280b65c46e7_18 e :=
  gap_iff check_d280b65c46e7_18 e
example : tests check_d280b65c46e7_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四条（节选）　网格化服务管理应当坚持党委领导、政府负责、社会协同、公众参与和法治保障、科技支撑的原则。
并列原则核对
-/
def check_17ccaf099dbb_4 : Rule := ⟨.principles, "网格化服务管理", "坚持", "党委领导", ["政府负责", "社会协同", "公众参与和法治保障", "科技支撑"]⟩
theorem rule_17ccaf099dbb_4 (e : Evidence) :
    review check_17ccaf099dbb_4 e = .unmet ↔ gap check_17ccaf099dbb_4 e :=
  gap_iff check_17ccaf099dbb_4 e
example : tests check_17ccaf099dbb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
