import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第七条（节选）　金华双龙风景名胜区详细规划编制范围外的镇和村庄的规划，应当符合金华双龙风景名胜区总体规划的要求。
规划方案核对
-/
def check_acbe2022b5f8_7 : Rule := ⟨.planning, "金华双龙风景名胜区详细规划编制范围外的镇和村庄的规划，", "符合", "金华双龙风景名胜区总体规划的要求", []⟩
theorem rule_acbe2022b5f8_7 (e : Evidence) :
    review check_acbe2022b5f8_7 e = .unmet ↔ gap check_acbe2022b5f8_7 e :=
  gap_iff check_acbe2022b5f8_7 e
example : tests check_acbe2022b5f8_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第九条（节选）　金华双龙风景名胜区内依法建设的住宅，其布局、高度、体量、造型和色彩等，应当符合风景名胜区规划要求，
规划方案核对
-/
def check_acbe2022b5f8_9 : Rule := ⟨.planning, "金华双龙风景名胜区内依法建设的住宅，其布局、高度、体量、造型和色彩等，", "符合", "风景名胜区规划要求", []⟩
theorem rule_acbe2022b5f8_9 (e : Evidence) :
    review check_acbe2022b5f8_9 e = .unmet ↔ gap check_acbe2022b5f8_9 e :=
  gap_iff check_acbe2022b5f8_9 e
example : tests check_acbe2022b5f8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十六条（节选）　农村生活垃圾收集、运输、处理经营者，应当执行环卫作业标准，
标准规范核对
-/
def check_d597e9f794cd_16 : Rule := ⟨.technical, "农村生活垃圾收集、运输、处理经营者，", "执行", "环卫作业标准", []⟩
theorem rule_d597e9f794cd_16 (e : Evidence) :
    review check_d597e9f794cd_16 e = .unmet ↔ gap check_d597e9f794cd_16 e :=
  gap_iff check_d597e9f794cd_16 e
example : tests check_d597e9f794cd_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十四条（节选）　新建、改建、扩建的住宅小区应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_1c4d12b4644d_14 : Rule := ⟨.technical, "新建、改建、扩建的住宅小区", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_1c4d12b4644d_14 (e : Evidence) :
    review check_1c4d12b4644d_14 e = .unmet ↔ gap check_1c4d12b4644d_14 e :=
  gap_iff check_1c4d12b4644d_14 e
example : tests check_1c4d12b4644d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第八条（节选）　海绵城市专项规划应当符合国土空间总体规划，
规划方案核对
-/
def check_bc4afa78558e_8 : Rule := ⟨.planning, "海绵城市专项规划", "符合", "国土空间总体规划", []⟩
theorem rule_bc4afa78558e_8 (e : Evidence) :
    review check_bc4afa78558e_8 e = .unmet ↔ gap check_bc4afa78558e_8 e :=
  gap_iff check_bc4afa78558e_8 e
example : tests check_bc4afa78558e_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第三条（节选）　本市火腿产业发展应当坚持质量为本、守正创新、市场导向、品牌驱动、全链协同、融合发展的原则。
并列原则核对
-/
def check_35b2ebe6b803_3 : Rule := ⟨.principles, "本市火腿产业发展", "坚持", "质量为本", ["守正创新", "市场导向", "品牌驱动", "全链协同", "融合发展"]⟩
theorem rule_35b2ebe6b803_3 (e : Evidence) :
    review check_35b2ebe6b803_3 e = .unmet ↔ gap check_35b2ebe6b803_3 e :=
  gap_iff check_35b2ebe6b803_3 e
example : tests check_35b2ebe6b803_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第八条（节选）　地理标志产品金华火腿原料应当符合《地理标志产品质量要求金华火腿》国家标准。
标准规范核对
-/
def check_35b2ebe6b803_8 : Rule := ⟨.technical, "地理标志产品金华火腿原料", "符合", "《地理标志产品质量要求金华火腿》国家标准", []⟩
theorem rule_35b2ebe6b803_8 (e : Evidence) :
    review check_35b2ebe6b803_8 e = .unmet ↔ gap check_35b2ebe6b803_8 e :=
  gap_iff check_35b2ebe6b803_8 e
example : tests check_35b2ebe6b803_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文节选
第十条（节选）　租赁厂房应当符合法律、法规、规章、消防技术标准的规定和经批准的规划用途要求。
规定要求核对
-/
def check_742a06ddc224_10 : Rule := ⟨.provisions, "租赁厂房", "符合", "法律、法规、规章、消防技术标准的规定和经批准的规划用途要求", []⟩
theorem rule_742a06ddc224_10 (e : Evidence) :
    review check_742a06ddc224_10 e = .unmet ↔ gap check_742a06ddc224_10 e :=
  gap_iff check_742a06ddc224_10 e
example : tests check_742a06ddc224_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
