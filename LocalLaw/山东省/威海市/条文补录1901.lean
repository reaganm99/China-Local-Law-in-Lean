import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第六条（节选）　鼓励和支持企业、事业单位、社会团体和个人依法通过投资、捐赠、租赁、设立基金和提供技术服务等方式，参与传统村落保护传承利用。
政策表述与事项
-/
def check_820066c043cf_6 : Rule := ⟨"", [.encourage, .support], .none, "企业、事业单位、社会团体和个人依法通过投资、捐赠、租赁、设立基金和提供技术服务等方式，参与传统村落保护传承利用"⟩
theorem rule_820066c043cf_6 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_6 e cs = .matchesText ↔ applies check_820066c043cf_6 e cs :=
  matches_iff check_820066c043cf_6 e cs
example : tests check_820066c043cf_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十六条（节选）　鼓励传统村落传承发展优秀乡风民俗、传统技艺、节庆活动，开展村史、村志以及历史文化故事编纂整理工作，推进传统村落集体记忆的活态传承。
政策表述与事项
-/
def check_820066c043cf_26 : Rule := ⟨"", [.encourage], .none, "传统村落传承发展优秀乡风民俗、传统技艺、节庆活动，开展村史、村志以及历史文化故事编纂整理工作，推进传统村落集体记忆的活态传承"⟩
theorem rule_820066c043cf_26 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_26 e cs = .matchesText ↔ applies check_820066c043cf_26 e cs :=
  matches_iff check_820066c043cf_26 e cs
example : tests check_820066c043cf_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十九条（节选）　鼓励和支持运用互联网、物联网、人工智能等现代信息技术开展传统村落数智化建设，并结合本地实际建设传统村落数字博物馆，促进传统文化遗产的保存、共享、展示和传播。
政策表述与事项
-/
def check_820066c043cf_29 : Rule := ⟨"", [.encourage, .support], .none, "运用互联网、物联网、人工智能等现代信息技术开展传统村落数智化建设，并结合本地实际建设传统村落数字博物馆，促进传统文化遗产的保存、共享、展示和传播"⟩
theorem rule_820066c043cf_29 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_29 e cs = .matchesText ↔ applies check_820066c043cf_29 e cs :=
  matches_iff check_820066c043cf_29 e cs
example : tests check_820066c043cf_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十三条（节选）　鼓励和支持农村集体经济组织和村民依法以农村土地经营权、传统建筑、房屋、资金等入股的方式，参与传统村落保护传承利用。
政策表述与事项
-/
def check_820066c043cf_33 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织和村民依法以农村土地经营权、传统建筑、房屋、资金等入股的方式，参与传统村落保护传承利用"⟩
theorem rule_820066c043cf_33 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_33 e cs = .matchesText ↔ applies check_820066c043cf_33 e cs :=
  matches_iff check_820066c043cf_33 e cs
example : tests check_820066c043cf_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十四条（节选）　鼓励高等学校、科研机构等单位和个人开展传统村落保护传承利用科学技术研究，促进科技成果的推广和应用，提高传统村落保护传承利用科学技术水平。
政策表述与事项
-/
def check_820066c043cf_34 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构等单位和个人开展传统村落保护传承利用科学技术研究，促进科技成果的推广和应用，提高传统村落保护传承利用科学技术水平"⟩
theorem rule_820066c043cf_34 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_34 e cs = .matchesText ↔ applies check_820066c043cf_34 e cs :=
  matches_iff check_820066c043cf_34 e cs
example : tests check_820066c043cf_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十五条（节选）　鼓励各类人才返乡创业，参与传统村落保护、公共事务和文化活动，发展符合传统村落保护传承利用要求的生态农业、手工艺、休闲旅游、康养旅居等新业态。
政策表述与事项
-/
def check_820066c043cf_35 : Rule := ⟨"", [.encourage], .none, "各类人才返乡创业，参与传统村落保护、公共事务和文化活动，发展符合传统村落保护传承利用要求的生态农业、手工艺、休闲旅游、康养旅居等新业态"⟩
theorem rule_820066c043cf_35 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_35 e cs = .matchesText ↔ applies check_820066c043cf_35 e cs :=
  matches_iff check_820066c043cf_35 e cs
example : tests check_820066c043cf_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十六条（节选）　鼓励、支持区（县级市）人民政府在传统村落较为集中的区域设立传统村落集中连片保护传承利用片区，充分发挥片区内历史文化、地方特产、绿色生态、田园风光等特色资源优势，促进农业、文化、旅游等产业融合发展，实现片区传统村落资源的整合优化。
政策表述与事项
-/
def check_820066c043cf_36 : Rule := ⟨"", [.encourage, .support], .none, "区（县级市）人民政府在传统村落较为集中的区域设立传统村落集中连片保护传承利用片区，充分发挥片区内历史文化、地方特产、绿色生态、田园风光等特色资源优势，促进农业、文化、旅游等产业融合发展，实现片区传统村落资源的整合优化"⟩
theorem rule_820066c043cf_36 (e : Evidence) (cs : List Claim) :
    review check_820066c043cf_36 e cs = .matchesText ↔ applies check_820066c043cf_36 e cs :=
  matches_iff check_820066c043cf_36 e cs
example : tests check_820066c043cf_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第八条（节选）　鼓励支持运用云计算、物联网、大数据、智能控制等技术，对城乡供水设施实施信息化、智能化建设改造，保障城乡供水安全。
政策表述与事项
-/
def check_0aad0ee87cbc_8 : Rule := ⟨"", [.encourage, .support], .none, "运用云计算、物联网、大数据、智能控制等技术，对城乡供水设施实施信息化、智能化建设改造，保障城乡供水安全"⟩
theorem rule_0aad0ee87cbc_8 (e : Evidence) (cs : List Claim) :
    review check_0aad0ee87cbc_8 e cs = .matchesText ↔ applies check_0aad0ee87cbc_8 e cs :=
  matches_iff check_0aad0ee87cbc_8 e cs
example : tests check_0aad0ee87cbc_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十一条（节选）　鼓励本市公立医院加强国际化医疗环境建设，健全医疗急救体系，探索开设国际门诊、国际病房，提高涉外医疗服务能力。
政策表述与事项
-/
def check_7ab13944d29f_11 : Rule := ⟨"", [.encourage], .none, "本市公立医院加强国际化医疗环境建设，健全医疗急救体系，探索开设国际门诊、国际病房，提高涉外医疗服务能力"⟩
theorem rule_7ab13944d29f_11 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_11 e cs = .matchesText ↔ applies check_7ab13944d29f_11 e cs :=
  matches_iff check_7ab13944d29f_11 e cs
example : tests check_7ab13944d29f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十一条（节选）　鼓励开展外语教学和外语志愿服务，提高市民对外交流能力。
政策表述与事项
-/
def check_7ab13944d29f_21 : Rule := ⟨"", [.encourage], .none, "开展外语教学和外语志愿服务，提高市民对外交流能力"⟩
theorem rule_7ab13944d29f_21 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_21 e cs = .matchesText ↔ applies check_7ab13944d29f_21 e cs :=
  matches_iff check_7ab13944d29f_21 e cs
example : tests check_7ab13944d29f_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十三条（节选）　支持驻威高等院校、科研院所开展国际间合作办学、学术交流和科研协作，丰富对外交流内涵。
政策表述与事项
-/
def check_7ab13944d29f_23 : Rule := ⟨"", [.support], .none, "驻威高等院校、科研院所开展国际间合作办学、学术交流和科研协作，丰富对外交流内涵"⟩
theorem rule_7ab13944d29f_23 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_23 e cs = .matchesText ↔ applies check_7ab13944d29f_23 e cs :=
  matches_iff check_7ab13944d29f_23 e cs
example : tests check_7ab13944d29f_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十五条（节选）　鼓励举办涉外文化交流活动，全方位、多角度地展示本市优秀传统文化，增进友谊，促进合作。
政策表述与事项
-/
def check_7ab13944d29f_25 : Rule := ⟨"", [.encourage], .none, "举办涉外文化交流活动，全方位、多角度地展示本市优秀传统文化，增进友谊，促进合作"⟩
theorem rule_7ab13944d29f_25 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_25 e cs = .matchesText ↔ applies check_7ab13944d29f_25 e cs :=
  matches_iff check_7ab13944d29f_25 e cs
example : tests check_7ab13944d29f_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十八条（节选）　鼓励本市医疗机构与国外医学院校、医疗机构和医学研究机构开展技术合作，引进高水平国际医疗机构。
政策表述与事项
-/
def check_7ab13944d29f_28 : Rule := ⟨"", [.encourage], .none, "本市医疗机构与国外医学院校、医疗机构和医学研究机构开展技术合作，引进高水平国际医疗机构"⟩
theorem rule_7ab13944d29f_28 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_28 e cs = .matchesText ↔ applies check_7ab13944d29f_28 e cs :=
  matches_iff check_7ab13944d29f_28 e cs
example : tests check_7ab13944d29f_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十八条（节选）　鼓励和支持本市企业开展境外投资合作，设立境外生产加工基地，参与境外工程项目建设。
政策表述与事项
-/
def check_7ab13944d29f_38 : Rule := ⟨"", [.encourage, .support], .none, "本市企业开展境外投资合作，设立境外生产加工基地，参与境外工程项目建设"⟩
theorem rule_7ab13944d29f_38 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_38 e cs = .matchesText ↔ applies check_7ab13944d29f_38 e cs :=
  matches_iff check_7ab13944d29f_38 e cs
example : tests check_7ab13944d29f_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十九条（节选）　鼓励和支持本市企业增强创新能力，提高质量管理水平，提升产品质量，参与国际标准制定，争取国际标准制定权。
政策表述与事项
-/
def check_7ab13944d29f_39 : Rule := ⟨"", [.encourage, .support], .none, "本市企业增强创新能力，提高质量管理水平，提升产品质量，参与国际标准制定，争取国际标准制定权"⟩
theorem rule_7ab13944d29f_39 (e : Evidence) (cs : List Claim) :
    review check_7ab13944d29f_39 e cs = .matchesText ↔ applies check_7ab13944d29f_39 e cs :=
  matches_iff check_7ab13944d29f_39 e cs
example : tests check_7ab13944d29f_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第八条（节选）　鼓励公民、法人或者其他组织以捐赠、资助、提供技术服务或者提出意见、建议等方式，参与本市城市风貌保护工作。
政策表述与事项
-/
def check_aa6d0d64f364_8 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织以捐赠、资助、提供技术服务或者提出意见、建议等方式，参与本市城市风貌保护工作"⟩
theorem rule_aa6d0d64f364_8 (e : Evidence) (cs : List Claim) :
    review check_aa6d0d64f364_8 e cs = .matchesText ↔ applies check_aa6d0d64f364_8 e cs :=
  matches_iff check_aa6d0d64f364_8 e cs
example : tests check_aa6d0d64f364_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十五条（节选）　鼓励将城市风貌保护项目对社会公众开放以及利用保护项目发展文化创意、文化研究和旅游休闲产业，或者以其他形式进行保护和利用。
政策表述与事项
-/
def check_aa6d0d64f364_45 : Rule := ⟨"", [.encourage], .none, "将城市风貌保护项目对社会公众开放以及利用保护项目发展文化创意、文化研究和旅游休闲产业，或者以其他形式进行保护和利用"⟩
theorem rule_aa6d0d64f364_45 (e : Evidence) (cs : List Claim) :
    review check_aa6d0d64f364_45 e cs = .matchesText ↔ applies check_aa6d0d64f364_45 e cs :=
  matches_iff check_aa6d0d64f364_45 e cs
example : tests check_aa6d0d64f364_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第九条（节选）　本市倡导树立尊老、养老、助老、爱老的社会主义良好道德风尚。
政策表述与事项
-/
def check_f9d788f9021c_9 : Rule := ⟨"本市", [.advocate], .none, "树立尊老、养老、助老、爱老的社会主义良好道德风尚"⟩
theorem rule_f9d788f9021c_9 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_9 e cs = .matchesText ↔ applies check_f9d788f9021c_9 e cs :=
  matches_iff check_f9d788f9021c_9 e cs
example : tests check_f9d788f9021c_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十三条（节选）　鼓励机关、企业事业单位和社会团体开放有关场所，为邻近社区的老年人提供用餐、文化、健身、娱乐等服务。
政策表述与事项
-/
def check_f9d788f9021c_23 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位和社会团体开放有关场所，为邻近社区的老年人提供用餐、文化、健身、娱乐等服务"⟩
theorem rule_f9d788f9021c_23 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_23 e cs = .matchesText ↔ applies check_f9d788f9021c_23 e cs :=
  matches_iff check_f9d788f9021c_23 e cs
example : tests check_f9d788f9021c_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十七条（节选）　鼓励和支持社会力量独立举办或者以承包、合资、合作等方式发展养老专业服务机构或者其他组织，并纳入家政服务业、扶持社会组织等政策扶持范围。
政策表述与事项
-/
def check_f9d788f9021c_27 : Rule := ⟨"", [.encourage, .support], .none, "社会力量独立举办或者以承包、合资、合作等方式发展养老专业服务机构或者其他组织，并纳入家政服务业、扶持社会组织等政策扶持范围"⟩
theorem rule_f9d788f9021c_27 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_27 e cs = .matchesText ↔ applies check_f9d788f9021c_27 e cs :=
  matches_iff check_f9d788f9021c_27 e cs
example : tests check_f9d788f9021c_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十九条（节选）　鼓励社区养老服务设施拓展日间照料、生活不能自理老年人托护和居家养老服务等功能，转型成为社区养老院，引入社会力量参与运营。
政策表述与事项
-/
def check_f9d788f9021c_29 : Rule := ⟨"", [.encourage], .none, "社区养老服务设施拓展日间照料、生活不能自理老年人托护和居家养老服务等功能，转型成为社区养老院，引入社会力量参与运营"⟩
theorem rule_f9d788f9021c_29 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_29 e cs = .matchesText ↔ applies check_f9d788f9021c_29 e cs :=
  matches_iff check_f9d788f9021c_29 e cs
example : tests check_f9d788f9021c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十条（节选）　鼓励农村地区依托经济条件较好的行政村，利用农村幸福院等场所，建设老年人集中居住社区，完善养老服务功能和配套设施，开展社区养老服务。
政策表述与事项
-/
def check_f9d788f9021c_30 : Rule := ⟨"", [.encourage], .none, "农村地区依托经济条件较好的行政村，利用农村幸福院等场所，建设老年人集中居住社区，完善养老服务功能和配套设施，开展社区养老服务"⟩
theorem rule_f9d788f9021c_30 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_30 e cs = .matchesText ↔ applies check_f9d788f9021c_30 e cs :=
  matches_iff check_f9d788f9021c_30 e cs
example : tests check_f9d788f9021c_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十四条（节选）　鼓励民间资本通过参资入股、整体租赁、委托管理等公建民营方式，建设和运营管理政府投资兴办的养老机构。
政策表述与事项
-/
def check_f9d788f9021c_34 : Rule := ⟨"", [.encourage], .none, "民间资本通过参资入股、整体租赁、委托管理等公建民营方式，建设和运营管理政府投资兴办的养老机构"⟩
theorem rule_f9d788f9021c_34 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_34 e cs = .matchesText ↔ applies check_f9d788f9021c_34 e cs :=
  matches_iff check_f9d788f9021c_34 e cs
example : tests check_f9d788f9021c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五十三条（节选）　鼓励高等院校和中等职业学校、技工院校开设居民养老服务和管理相关专业，加快培养老年医学、康复、护理、营养、心理和社会工作等专业人才，扩大养老专业人才的培养规模。
政策表述与事项
-/
def check_f9d788f9021c_53 : Rule := ⟨"", [.encourage], .none, "高等院校和中等职业学校、技工院校开设居民养老服务和管理相关专业，加快培养老年医学、康复、护理、营养、心理和社会工作等专业人才，扩大养老专业人才的培养规模"⟩
theorem rule_f9d788f9021c_53 (e : Evidence) (cs : List Claim) :
    review check_f9d788f9021c_53 e cs = .matchesText ↔ applies check_f9d788f9021c_53 e cs :=
  matches_iff check_f9d788f9021c_53 e cs
example : tests check_f9d788f9021c_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十九条（节选）　鼓励单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，为社会弱势群体提供帮助。
政策表述与事项
-/
def check_7605d4e0e6dc_29 : Rule := ⟨"", [.encourage], .none, "单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，为社会弱势群体提供帮助"⟩
theorem rule_7605d4e0e6dc_29 (e : Evidence) (cs : List Claim) :
    review check_7605d4e0e6dc_29 e cs = .matchesText ↔ applies check_7605d4e0e6dc_29 e cs :=
  matches_iff check_7605d4e0e6dc_29 e cs
example : tests check_7605d4e0e6dc_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十条（节选）　鼓励实施与自身能力相符的见义勇为行为。
政策表述与事项
-/
def check_7605d4e0e6dc_30 : Rule := ⟨"", [.encourage], .none, "实施与自身能力相符的见义勇为行为"⟩
theorem rule_7605d4e0e6dc_30 (e : Evidence) (cs : List Claim) :
    review check_7605d4e0e6dc_30 e cs = .matchesText ↔ applies check_7605d4e0e6dc_30 e cs :=
  matches_iff check_7605d4e0e6dc_30 e cs
example : tests check_7605d4e0e6dc_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十八条（节选）　鼓励国家机关、企业事业单位、村民委员会、居民委员会和其他组织利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供饮用水、饭菜加热、遮风避雨和便携设备充电等便利服务。
政策表述与事项
-/
def check_7605d4e0e6dc_38 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、村民委员会、居民委员会和其他组织利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供饮用水、饭菜加热、遮风避雨和便携设备充电等便利服务"⟩
theorem rule_7605d4e0e6dc_38 (e : Evidence) (cs : List Claim) :
    review check_7605d4e0e6dc_38 e cs = .matchesText ↔ applies check_7605d4e0e6dc_38 e cs :=
  matches_iff check_7605d4e0e6dc_38 e cs
example : tests check_7605d4e0e6dc_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十七条（节选）　鼓励金融机构开发符合文登西洋参产业特点的信贷产品，创新金融产品和服务模式。
政策表述与事项
-/
def check_f1b72052fde5_17 : Rule := ⟨"", [.encourage], .none, "金融机构开发符合文登西洋参产业特点的信贷产品，创新金融产品和服务模式"⟩
theorem rule_f1b72052fde5_17 (e : Evidence) (cs : List Claim) :
    review check_f1b72052fde5_17 e cs = .matchesText ↔ applies check_f1b72052fde5_17 e cs :=
  matches_iff check_f1b72052fde5_17 e cs
example : tests check_f1b72052fde5_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十八条（节选）　鼓励企业、高等学校、科研机构建立产学研合作机制，开展多学科、跨领域协同创新和全产业链技术攻关，研发推广新技术、新工艺、新设备等。
政策表述与事项
-/
def check_f1b72052fde5_18 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构建立产学研合作机制，开展多学科、跨领域协同创新和全产业链技术攻关，研发推广新技术、新工艺、新设备等"⟩
theorem rule_f1b72052fde5_18 (e : Evidence) (cs : List Claim) :
    review check_f1b72052fde5_18 e cs = .matchesText ↔ applies check_f1b72052fde5_18 e cs :=
  matches_iff check_f1b72052fde5_18 e cs
example : tests check_f1b72052fde5_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二十七条（节选）　支持高等学校、科研机构、企业开展文登西洋参重茬地改良和参粮轮作等技术攻关，建立技术示范基地，推广土壤改良的先进技术和经验。
政策表述与事项
-/
def check_f1b72052fde5_27 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业开展文登西洋参重茬地改良和参粮轮作等技术攻关，建立技术示范基地，推广土壤改良的先进技术和经验"⟩
theorem rule_f1b72052fde5_27 (e : Evidence) (cs : List Claim) :
    review check_f1b72052fde5_27 e cs = .matchesText ↔ applies check_f1b72052fde5_27 e cs :=
  matches_iff check_f1b72052fde5_27 e cs
example : tests check_f1b72052fde5_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二十九条（节选）　鼓励文登西洋参生产经营者与仓储物流企业合作，提供产地加工包装、质量检测、储存养护与运输配送等一体化物流服务。
政策表述与事项
-/
def check_f1b72052fde5_29 : Rule := ⟨"", [.encourage], .none, "文登西洋参生产经营者与仓储物流企业合作，提供产地加工包装、质量检测、储存养护与运输配送等一体化物流服务"⟩
theorem rule_f1b72052fde5_29 (e : Evidence) (cs : List Claim) :
    review check_f1b72052fde5_29 e cs = .matchesText ↔ applies check_f1b72052fde5_29 e cs :=
  matches_iff check_f1b72052fde5_29 e cs
example : tests check_f1b72052fde5_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十六条（节选）　鼓励和支持海洋牧场配备水下在线监测系统，实时监测海洋牧场环境和渔业资源变化情况。
政策表述与事项
-/
def check_d5cae19aab85_16 : Rule := ⟨"", [.encourage, .support], .none, "海洋牧场配备水下在线监测系统，实时监测海洋牧场环境和渔业资源变化情况"⟩
theorem rule_d5cae19aab85_16 (e : Evidence) (cs : List Claim) :
    review check_d5cae19aab85_16 e cs = .matchesText ↔ applies check_d5cae19aab85_16 e cs :=
  matches_iff check_d5cae19aab85_16 e cs
example : tests check_d5cae19aab85_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第七条（节选）　鼓励、支持温泉资源勘查、开采、利用和保护等领域的科技创新、科技成果应用推广，提高温泉资源保护利用相关领域的科学技术水平。
政策表述与事项
-/
def check_5aebaae81f5b_7 : Rule := ⟨"", [.encourage, .support], .none, "温泉资源勘查、开采、利用和保护等领域的科技创新、科技成果应用推广，提高温泉资源保护利用相关领域的科学技术水平"⟩
theorem rule_5aebaae81f5b_7 (e : Evidence) (cs : List Claim) :
    review check_5aebaae81f5b_7 e cs = .matchesText ↔ applies check_5aebaae81f5b_7 e cs :=
  matches_iff check_5aebaae81f5b_7 e cs
example : tests check_5aebaae81f5b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第五条（节选）　鼓励和引导社会资本、公益组织参与生活垃圾资源化利用工作。
政策表述与事项
-/
def check_4bcd00716b3e_5 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本、公益组织参与生活垃圾资源化利用工作"⟩
theorem rule_4bcd00716b3e_5 (e : Evidence) (cs : List Claim) :
    review check_4bcd00716b3e_5 e cs = .matchesText ↔ applies check_4bcd00716b3e_5 e cs :=
  matches_iff check_4bcd00716b3e_5 e cs
example : tests check_4bcd00716b3e_5 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十一条（节选）　鼓励和支持资源化利用企业利用互联网、大数据和云计算等现代信息技术手段，建立可回收物在线回收交易平台，提高单位和个人交投可回收物的便利化水平。
政策表述与事项
-/
def check_4bcd00716b3e_11 : Rule := ⟨"", [.encourage, .support], .none, "资源化利用企业利用互联网、大数据和云计算等现代信息技术手段，建立可回收物在线回收交易平台，提高单位和个人交投可回收物的便利化水平"⟩
theorem rule_4bcd00716b3e_11 (e : Evidence) (cs : List Claim) :
    review check_4bcd00716b3e_11 e cs = .matchesText ↔ applies check_4bcd00716b3e_11 e cs :=
  matches_iff check_4bcd00716b3e_11 e cs
example : tests check_4bcd00716b3e_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十二条（节选）　鼓励和支持建设集中规范的可回收物交易市场，促进可回收物交易和流通。
政策表述与事项
-/
def check_4bcd00716b3e_12 : Rule := ⟨"", [.encourage, .support], .none, "建设集中规范的可回收物交易市场，促进可回收物交易和流通"⟩
theorem rule_4bcd00716b3e_12 (e : Evidence) (cs : List Claim) :
    review check_4bcd00716b3e_12 e cs = .matchesText ↔ applies check_4bcd00716b3e_12 e cs :=
  matches_iff check_4bcd00716b3e_12 e cs
example : tests check_4bcd00716b3e_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十四条（节选）　鼓励将厨余垃圾与园林废弃物、秸秆、粪便等有机物混合，进行综合利用。
政策表述与事项
-/
def check_4bcd00716b3e_14 : Rule := ⟨"", [.encourage], .none, "将厨余垃圾与园林废弃物、秸秆、粪便等有机物混合，进行综合利用"⟩
theorem rule_4bcd00716b3e_14 (e : Evidence) (cs : List Claim) :
    review check_4bcd00716b3e_14 e cs = .matchesText ↔ applies check_4bcd00716b3e_14 e cs :=
  matches_iff check_4bcd00716b3e_14 e cs
example : tests check_4bcd00716b3e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十四条（节选）　鼓励新建建筑工程执行优于国家、地方或者行业标准的建筑节能与绿色建筑标准，推广使用建筑节能新技术、新工艺、新材料和新设备。
政策表述与事项
-/
def check_a351da003a05_34 : Rule := ⟨"", [.encourage], .none, "新建建筑工程执行优于国家、地方或者行业标准的建筑节能与绿色建筑标准，推广使用建筑节能新技术、新工艺、新材料和新设备"⟩
theorem rule_a351da003a05_34 (e : Evidence) (cs : List Claim) :
    review check_a351da003a05_34 e cs = .matchesText ↔ applies check_a351da003a05_34 e cs :=
  matches_iff check_a351da003a05_34 e cs
example : tests check_a351da003a05_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十四条（节选）　倡导自媒体参与精致城市建设的各项公益活动宣传。
政策表述与事项
-/
def check_a351da003a05_74 : Rule := ⟨"", [.advocate], .none, "自媒体参与精致城市建设的各项公益活动宣传"⟩
theorem rule_a351da003a05_74 (e : Evidence) (cs : List Claim) :
    review check_a351da003a05_74 e cs = .matchesText ↔ applies check_a351da003a05_74 e cs :=
  matches_iff check_a351da003a05_74 e cs
example : tests check_a351da003a05_74 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第七条（节选）　鼓励村（居）民委员会在村规民约或者居民公约中规定村（居）民保护饮用水水源地的义务，落实保护措施。
政策表述与事项
-/
def check_ccbaa8488601_7 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会在村规民约或者居民公约中规定村（居）民保护饮用水水源地的义务，落实保护措施"⟩
theorem rule_ccbaa8488601_7 (e : Evidence) (cs : List Claim) :
    review check_ccbaa8488601_7 e cs = .matchesText ↔ applies check_ccbaa8488601_7 e cs :=
  matches_iff check_ccbaa8488601_7 e cs
example : tests check_ccbaa8488601_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
