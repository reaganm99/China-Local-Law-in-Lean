import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二条（节选）　本条例所称农村可再生能源，是指主要用于农业生产、农民生活的生物质能、太阳能、风能、水能、地热能、海洋能等非化石能源。
地方用语在完整释义下的个案归类
-/
def check_32692cda7987_2 : Rule :=
  ⟨"农村可再生能源", "主要用于农业生产、农民生活的生物质能、太阳能、风能、水能、地热能、海洋能等非化石能源"⟩
theorem rule_32692cda7987_2 (e : Review) :
    assess check_32692cda7987_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_32692cda7987_2.term = .yes ∧
      ((e.description check_32692cda7987_2.meaning = .yes ∧ e.usage check_32692cda7987_2.term = .no) ∨
       (e.description check_32692cda7987_2.meaning = .no ∧ e.usage check_32692cda7987_2.term = .yes)) :=
  conflict_iff check_32692cda7987_2 e
example : tests check_32692cda7987_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二条（节选）　本条例所称口岸是指经国务院或者省人民政府批准，供人员、货物和交通运输工具出入境的港口、机场、车站等。
地方用语在完整释义下的个案归类
-/
def check_f9bad2dc8c42_2 : Rule :=
  ⟨"口岸", "经国务院或者省人民政府批准，供人员、货物和交通运输工具出入境的港口、机场、车站等"⟩
theorem rule_f9bad2dc8c42_2 (e : Review) :
    assess check_f9bad2dc8c42_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9bad2dc8c42_2.term = .yes ∧
      ((e.description check_f9bad2dc8c42_2.meaning = .yes ∧ e.usage check_f9bad2dc8c42_2.term = .no) ∨
       (e.description check_f9bad2dc8c42_2.meaning = .no ∧ e.usage check_f9bad2dc8c42_2.term = .yes)) :=
  conflict_iff check_f9bad2dc8c42_2 e
example : tests check_f9bad2dc8c42_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三条（节选）　本条例所称司法鉴定，是指司法鉴定机构和司法鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行检验、鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类鉴定以及诉讼需要的会计、知识产权、建设工程、产品质量、海事、交通、电子数据等其他类鉴定。
地方用语在完整释义下的个案归类
-/
def check_980f8451f170_3 : Rule :=
  ⟨"司法鉴定", "司法鉴定机构和司法鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行检验、鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类鉴定以及诉讼需要的会计、知识产权、建设工程、产品质量、海事、交通、电子数据等其他类鉴定"⟩
theorem rule_980f8451f170_3 (e : Review) :
    assess check_980f8451f170_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_980f8451f170_3.term = .yes ∧
      ((e.description check_980f8451f170_3.meaning = .yes ∧ e.usage check_980f8451f170_3.term = .no) ∨
       (e.description check_980f8451f170_3.meaning = .no ∧ e.usage check_980f8451f170_3.term = .yes)) :=
  conflict_iff check_980f8451f170_3 e
example : tests check_980f8451f170_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第七十六条（节选）　本条例所称单位，是指机关、团体、企业事业单位以及其他应当纳入消防监督检查范围的个体经济组织等。
地方用语在完整释义下的个案归类
-/
def check_ca9dd422bfcd_76 : Rule :=
  ⟨"单位", "机关、团体、企业事业单位以及其他应当纳入消防监督检查范围的个体经济组织等"⟩
theorem rule_ca9dd422bfcd_76 (e : Review) :
    assess check_ca9dd422bfcd_76 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ca9dd422bfcd_76.term = .yes ∧
      ((e.description check_ca9dd422bfcd_76.meaning = .yes ∧ e.usage check_ca9dd422bfcd_76.term = .no) ∨
       (e.description check_ca9dd422bfcd_76.meaning = .no ∧ e.usage check_ca9dd422bfcd_76.term = .yes)) :=
  conflict_iff check_ca9dd422bfcd_76 e
example : tests check_ca9dd422bfcd_76 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十四条（节选）　本条例所称职业危害因素，是指在生产劳动或者在其他职业活动中存在的危害劳动者身体健康、影响劳动能力的物理性、化学性、生物性等因素的总称。
地方用语在完整释义下的个案归类
-/
def check_35c975c35eb8_44 : Rule :=
  ⟨"职业危害因素", "在生产劳动或者在其他职业活动中存在的危害劳动者身体健康、影响劳动能力的物理性、化学性、生物性等因素的总称"⟩
theorem rule_35c975c35eb8_44 (e : Review) :
    assess check_35c975c35eb8_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_35c975c35eb8_44.term = .yes ∧
      ((e.description check_35c975c35eb8_44.meaning = .yes ∧ e.usage check_35c975c35eb8_44.term = .no) ∨
       (e.description check_35c975c35eb8_44.meaning = .no ∧ e.usage check_35c975c35eb8_44.term = .yes)) :=
  conflict_iff check_35c975c35eb8_44 e
example : tests check_35c975c35eb8_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第二条（节选）　本条例所称能源，是指煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源。
地方用语在完整释义下的个案归类
-/
def check_62624f09fc8b_2 : Rule :=
  ⟨"能源", "煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源"⟩
theorem rule_62624f09fc8b_2 (e : Review) :
    assess check_62624f09fc8b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_62624f09fc8b_2.term = .yes ∧
      ((e.description check_62624f09fc8b_2.meaning = .yes ∧ e.usage check_62624f09fc8b_2.term = .no) ∨
       (e.description check_62624f09fc8b_2.meaning = .no ∧ e.usage check_62624f09fc8b_2.term = .yes)) :=
  conflict_iff check_62624f09fc8b_2 e
example : tests check_62624f09fc8b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
