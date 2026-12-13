import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十五条（节选）　本条例所称承办单位，是指按照有关机关、组织的要求，具体承办代表建议、批评和意见的市人民代表大会专门委员会、常务委员会工作机构，市人民政府有关部门、区人民政府，市监察委员会，市高级人民法院和市人民检察院工作机构以及其他机关和组织的有关部门或者工作机构。
本法规术语与完整定义的双向比对
-/
def check_c744bcdb48a6_35 : Rule :=
  ⟨"承办单位", "按照有关机关、组织的要求，具体承办代表建议、批评和意见的市人民代表大会专门委员会、常务委员会工作机构，市人民政府有关部门、区人民政府，市监察委员会，市高级人民法院和市人民检察院工作机构以及其他机关和组织的有关部门或者工作机构"⟩
theorem rule_c744bcdb48a6_35 (e : Review) :
    assess check_c744bcdb48a6_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c744bcdb48a6_35.term = .yes ∧
      ((e.description check_c744bcdb48a6_35.meaning = .yes ∧ e.usage check_c744bcdb48a6_35.term = .no) ∨
       (e.description check_c744bcdb48a6_35.meaning = .no ∧ e.usage check_c744bcdb48a6_35.term = .yes)) :=
  conflict_iff check_c744bcdb48a6_35 e
example : tests check_c744bcdb48a6_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第九十一条（节选）　本条例所称的各项建设工程，指新建、改建、扩建、翻建各类建筑物、构筑物以及城乡市政和交通工程。
本法规术语与完整定义的双向比对
-/
def check_6265f046b122_91 : Rule :=
  ⟨"各项建设工程", "新建、改建、扩建、翻建各类建筑物、构筑物以及城乡市政和交通工程"⟩
theorem rule_6265f046b122_91 (e : Review) :
    assess check_6265f046b122_91 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6265f046b122_91.term = .yes ∧
      ((e.description check_6265f046b122_91.meaning = .yes ∧ e.usage check_6265f046b122_91.term = .no) ∨
       (e.description check_6265f046b122_91.meaning = .no ∧ e.usage check_6265f046b122_91.term = .yes)) :=
  conflict_iff check_6265f046b122_91 e
example : tests check_6265f046b122_91 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二条（节选）　本条例所称城市基础设施特许经营，是指中华人民共和国境内外的企业和其他经济组织依法取得政府授予的特许经营权，在一定期限和范围内经营城市基础设施，提供公共产品或者公共服务。
本法规术语与完整定义的双向比对
-/
def check_fa34ceb6e8d4_2 : Rule :=
  ⟨"城市基础设施特许经营", "中华人民共和国境内外的企业和其他经济组织依法取得政府授予的特许经营权，在一定期限和范围内经营城市基础设施，提供公共产品或者公共服务"⟩
theorem rule_fa34ceb6e8d4_2 (e : Review) :
    assess check_fa34ceb6e8d4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fa34ceb6e8d4_2.term = .yes ∧
      ((e.description check_fa34ceb6e8d4_2.meaning = .yes ∧ e.usage check_fa34ceb6e8d4_2.term = .no) ∨
       (e.description check_fa34ceb6e8d4_2.meaning = .no ∧ e.usage check_fa34ceb6e8d4_2.term = .yes)) :=
  conflict_iff check_fa34ceb6e8d4_2 e
example : tests check_fa34ceb6e8d4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十三条（节选）　本办法所称商品存在质量问题，是指经营者为消费者提供的商品不符合《中华人民共和国产品质量法》规定的产品质量要求。
本法规术语与完整定义的双向比对
-/
def check_6a7f1ac0321c_23 : Rule :=
  ⟨"商品存在质量问题", "经营者为消费者提供的商品不符合《中华人民共和国产品质量法》规定的产品质量要求"⟩
theorem rule_6a7f1ac0321c_23 (e : Review) :
    assess check_6a7f1ac0321c_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6a7f1ac0321c_23.term = .yes ∧
      ((e.description check_6a7f1ac0321c_23.meaning = .yes ∧ e.usage check_6a7f1ac0321c_23.term = .no) ∨
       (e.description check_6a7f1ac0321c_23.meaning = .no ∧ e.usage check_6a7f1ac0321c_23.term = .yes)) :=
  conflict_iff check_6a7f1ac0321c_23 e
example : tests check_6a7f1ac0321c_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二条（节选）　本条例所称接诉即办工作，是指本市对自然人、法人或者其他组织（以下统称诉求人）提出的涉及本行政区域的咨询、求助、投诉、举报、建议等诉求给予快速响应、高效办理、及时反馈和主动治理的为民服务机制。
本法规术语与完整定义的双向比对
-/
def check_d0b8878945dc_2 : Rule :=
  ⟨"接诉即办工作", "本市对自然人、法人或者其他组织（以下统称诉求人）提出的涉及本行政区域的咨询、求助、投诉、举报、建议等诉求给予快速响应、高效办理、及时反馈和主动治理的为民服务机制"⟩
theorem rule_d0b8878945dc_2 (e : Review) :
    assess check_d0b8878945dc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d0b8878945dc_2.term = .yes ∧
      ((e.description check_d0b8878945dc_2.meaning = .yes ∧ e.usage check_d0b8878945dc_2.term = .no) ∨
       (e.description check_d0b8878945dc_2.meaning = .no ∧ e.usage check_d0b8878945dc_2.term = .yes)) :=
  conflict_iff check_d0b8878945dc_2 e
example : tests check_d0b8878945dc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十六条（节选）　本条例所称轨道交通设施是指为保障轨道交通系统正常安全运营而设置的轨道、隧道、高架、车站（含出入口、通道、通风亭和冷却塔）、车辆基地、护栏护网、疏散平台等。
本法规术语与完整定义的双向比对
-/
def check_74c873796ae2_76 : Rule :=
  ⟨"轨道交通设施", "为保障轨道交通系统正常安全运营而设置的轨道、隧道、高架、车站（含出入口、通道、通风亭和冷却塔）、车辆基地、护栏护网、疏散平台等"⟩
theorem rule_74c873796ae2_76 (e : Review) :
    assess check_74c873796ae2_76 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_74c873796ae2_76.term = .yes ∧
      ((e.description check_74c873796ae2_76.meaning = .yes ∧ e.usage check_74c873796ae2_76.term = .no) ∨
       (e.description check_74c873796ae2_76.meaning = .no ∧ e.usage check_74c873796ae2_76.term = .yes)) :=
  conflict_iff check_74c873796ae2_76 e
example : tests check_74c873796ae2_76 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
