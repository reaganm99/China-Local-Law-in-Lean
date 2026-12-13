import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第四十二条（节选）　本办法所称紧急情况，是指《福建省物业管理条例》规定的危及房屋使用安全或者公共安全的情况。
本法规术语与完整定义的双向比对
-/
def check_a7b399073dfb_42 : Rule :=
  ⟨"紧急情况", "《福建省物业管理条例》规定的危及房屋使用安全或者公共安全的情况"⟩
theorem rule_a7b399073dfb_42 (e : Review) :
    assess check_a7b399073dfb_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a7b399073dfb_42.term = .yes ∧
      ((e.description check_a7b399073dfb_42.meaning = .yes ∧ e.usage check_a7b399073dfb_42.term = .no) ∨
       (e.description check_a7b399073dfb_42.meaning = .no ∧ e.usage check_a7b399073dfb_42.term = .yes)) :=
  conflict_iff check_a7b399073dfb_42 e
example : tests check_a7b399073dfb_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第二条（节选）　本规定所称台湾同胞投资是指在台湾地区的公司、企业及其他经济组织或个人作为投资者在福州市投资。
本法规术语与完整定义的双向比对
-/
def check_5c8eb3e0c3f6_2 : Rule :=
  ⟨"台湾同胞投资", "在台湾地区的公司、企业及其他经济组织或个人作为投资者在福州市投资"⟩
theorem rule_5c8eb3e0c3f6_2 (e : Review) :
    assess check_5c8eb3e0c3f6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c8eb3e0c3f6_2.term = .yes ∧
      ((e.description check_5c8eb3e0c3f6_2.meaning = .yes ∧ e.usage check_5c8eb3e0c3f6_2.term = .no) ∨
       (e.description check_5c8eb3e0c3f6_2.meaning = .no ∧ e.usage check_5c8eb3e0c3f6_2.term = .yes)) :=
  conflict_iff check_5c8eb3e0c3f6_2 e
example : tests check_5c8eb3e0c3f6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第四十三条（节选）　本办法所称二次供水，是指将城市公共供水或者自建设施供水经储存、加压或者净化处理后向用户提供用水。
本法规术语与完整定义的双向比对
-/
def check_d57f67a8d2c5_43 : Rule :=
  ⟨"二次供水", "将城市公共供水或者自建设施供水经储存、加压或者净化处理后向用户提供用水"⟩
theorem rule_d57f67a8d2c5_43 (e : Review) :
    assess check_d57f67a8d2c5_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d57f67a8d2c5_43.term = .yes ∧
      ((e.description check_d57f67a8d2c5_43.meaning = .yes ∧ e.usage check_d57f67a8d2c5_43.term = .no) ∨
       (e.description check_d57f67a8d2c5_43.meaning = .no ∧ e.usage check_d57f67a8d2c5_43.term = .yes)) :=
  conflict_iff check_d57f67a8d2c5_43 e
example : tests check_d57f67a8d2c5_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第三条（节选）　本办法所称城市排水设施是指用于接纳、输送处理雨水、污水的管网、泵站、沟渠、出水口、污水处理厂及其附属设施，包括城市公共排水设施和自建排水设施。
本法规术语与完整定义的双向比对
-/
def check_148c18c0bd02_3 : Rule :=
  ⟨"城市排水设施", "用于接纳、输送处理雨水、污水的管网、泵站、沟渠、出水口、污水处理厂及其附属设施，包括城市公共排水设施和自建排水设施"⟩
theorem rule_148c18c0bd02_3 (e : Review) :
    assess check_148c18c0bd02_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_148c18c0bd02_3.term = .yes ∧
      ((e.description check_148c18c0bd02_3.meaning = .yes ∧ e.usage check_148c18c0bd02_3.term = .no) ∨
       (e.description check_148c18c0bd02_3.meaning = .no ∧ e.usage check_148c18c0bd02_3.term = .yes)) :=
  conflict_iff check_148c18c0bd02_3 e
example : tests check_148c18c0bd02_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第三条（节选）　本规定所称摩崖石刻，是指在岩体表面或者崖壁上，凿刻的单体造像、造像群，或者刻写的各种书体文字。
本法规术语与完整定义的双向比对
-/
def check_f727615c6232_3 : Rule :=
  ⟨"摩崖石刻", "在岩体表面或者崖壁上，凿刻的单体造像、造像群，或者刻写的各种书体文字"⟩
theorem rule_f727615c6232_3 (e : Review) :
    assess check_f727615c6232_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f727615c6232_3.term = .yes ∧
      ((e.description check_f727615c6232_3.meaning = .yes ∧ e.usage check_f727615c6232_3.term = .no) ∨
       (e.description check_f727615c6232_3.meaning = .no ∧ e.usage check_f727615c6232_3.term = .yes)) :=
  conflict_iff check_f727615c6232_3 e
example : tests check_f727615c6232_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十六条（节选）　本条例所称规划用地区域，是指长乐牛山、仙岐村一线以东，连接金峰的货运专线以南，东面、南面临海，总规划用地面积约23.8平方公里。
本法规术语与完整定义的双向比对
-/
def check_e74110da441e_36 : Rule :=
  ⟨"规划用地区域", "长乐牛山、仙岐村一线以东，连接金峰的货运专线以南，东面、南面临海，总规划用地面积约23.8平方公里"⟩
theorem rule_e74110da441e_36 (e : Review) :
    assess check_e74110da441e_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e74110da441e_36.term = .yes ∧
      ((e.description check_e74110da441e_36.meaning = .yes ∧ e.usage check_e74110da441e_36.term = .no) ∨
       (e.description check_e74110da441e_36.meaning = .no ∧ e.usage check_e74110da441e_36.term = .yes)) :=
  conflict_iff check_e74110da441e_36 e
example : tests check_e74110da441e_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
