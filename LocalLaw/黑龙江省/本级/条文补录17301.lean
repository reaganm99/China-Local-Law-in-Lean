import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第三条（节选）　本条例所称义务植树，是指适龄公民为国土绿化无报酬地完成法定工作量的植树、种草、种花、整地、育苗、抚育、管护以及其他与绿化有关的任务。
地方用语在完整释义下的个案归类
-/
def check_b4b01a578af5_3 : Rule :=
  ⟨"义务植树", "适龄公民为国土绿化无报酬地完成法定工作量的植树、种草、种花、整地、育苗、抚育、管护以及其他与绿化有关的任务"⟩
theorem rule_b4b01a578af5_3 (e : Review) :
    assess check_b4b01a578af5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b4b01a578af5_3.term = .yes ∧
      ((e.description check_b4b01a578af5_3.meaning = .yes ∧ e.usage check_b4b01a578af5_3.term = .no) ∨
       (e.description check_b4b01a578af5_3.meaning = .no ∧ e.usage check_b4b01a578af5_3.term = .yes)) :=
  conflict_iff check_b4b01a578af5_3 e
example : tests check_b4b01a578af5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二条（节选）　本条例所称农村可再生能源，是指农村生产生活中使用的生物质能(沼气、秸秆气化、秸秆固化等)、太阳能、风能、地热能、微水能等非化石能源。
地方用语在完整释义下的个案归类
-/
def check_fbffbd5cd8bd_2 : Rule :=
  ⟨"农村可再生能源", "农村生产生活中使用的生物质能(沼气、秸秆气化、秸秆固化等)、太阳能、风能、地热能、微水能等非化石能源"⟩
theorem rule_fbffbd5cd8bd_2 (e : Review) :
    assess check_fbffbd5cd8bd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fbffbd5cd8bd_2.term = .yes ∧
      ((e.description check_fbffbd5cd8bd_2.meaning = .yes ∧ e.usage check_fbffbd5cd8bd_2.term = .no) ∨
       (e.description check_fbffbd5cd8bd_2.meaning = .no ∧ e.usage check_fbffbd5cd8bd_2.term = .yes)) :=
  conflict_iff check_fbffbd5cd8bd_2 e
example : tests check_fbffbd5cd8bd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二条（节选）　本条例所称唐渤海国上京龙泉府遗址（以下简称渤海上京遗址），是指位于宁安市境内的唐渤海国上京龙泉府都城遗址和渤海镇、三灵乡涉及的三灵坟等渤海遗迹。
地方用语在完整释义下的个案归类
-/
def check_65200513a5f1_2 : Rule :=
  ⟨"唐渤海国上京龙泉府遗址（以下简称渤海上京遗址）", "位于宁安市境内的唐渤海国上京龙泉府都城遗址和渤海镇、三灵乡涉及的三灵坟等渤海遗迹"⟩
theorem rule_65200513a5f1_2 (e : Review) :
    assess check_65200513a5f1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65200513a5f1_2.term = .yes ∧
      ((e.description check_65200513a5f1_2.meaning = .yes ∧ e.usage check_65200513a5f1_2.term = .no) ∨
       (e.description check_65200513a5f1_2.meaning = .no ∧ e.usage check_65200513a5f1_2.term = .yes)) :=
  conflict_iff check_65200513a5f1_2 e
example : tests check_65200513a5f1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十九条（节选）　本条例所称医疗机构，是指二级以上医疗机构或者用人单位指定的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_5fdd8cd342ff_29 : Rule :=
  ⟨"医疗机构", "二级以上医疗机构或者用人单位指定的医疗机构"⟩
theorem rule_5fdd8cd342ff_29 (e : Review) :
    assess check_5fdd8cd342ff_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5fdd8cd342ff_29.term = .yes ∧
      ((e.description check_5fdd8cd342ff_29.meaning = .yes ∧ e.usage check_5fdd8cd342ff_29.term = .no) ∨
       (e.description check_5fdd8cd342ff_29.meaning = .no ∧ e.usage check_5fdd8cd342ff_29.term = .yes)) :=
  conflict_iff check_5fdd8cd342ff_29 e
example : tests check_5fdd8cd342ff_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十九条（节选）　本条例所称工（农）疗机构是指集劳动和康复为一体的，组织精神、智力等残疾人员参加适当生产劳动、实施康复治疗与训练、开展生活与职业技能训练的集中安置残疾人机构，包括精神病院附设的工疗康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者农疗站等。
地方用语在完整释义下的个案归类
-/
def check_0c10d98d54c1_59 : Rule :=
  ⟨"工（农）疗机构", "集劳动和康复为一体的，组织精神、智力等残疾人员参加适当生产劳动、实施康复治疗与训练、开展生活与职业技能训练的集中安置残疾人机构，包括精神病院附设的工疗康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者农疗站等"⟩
theorem rule_0c10d98d54c1_59 (e : Review) :
    assess check_0c10d98d54c1_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0c10d98d54c1_59.term = .yes ∧
      ((e.description check_0c10d98d54c1_59.meaning = .yes ∧ e.usage check_0c10d98d54c1_59.term = .no) ∨
       (e.description check_0c10d98d54c1_59.meaning = .no ∧ e.usage check_0c10d98d54c1_59.term = .yes)) :=
  conflict_iff check_0c10d98d54c1_59 e
example : tests check_0c10d98d54c1_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二条（节选）　本条例所称气象灾害，是指暴雨（雪）、寒潮、低温、霜冻、干旱、高温、大风、沙尘暴、冰雹、雷电、大雾等直接造成的灾害以及由此引发的洪涝灾害、地质灾害、生物灾害、森林火灾、草原火灾、道路结冰、雪阻、环境污染、疾病流行等衍生灾害。
地方用语在完整释义下的个案归类
-/
def check_4d08e0b01843_2 : Rule :=
  ⟨"气象灾害", "暴雨（雪）、寒潮、低温、霜冻、干旱、高温、大风、沙尘暴、冰雹、雷电、大雾等直接造成的灾害以及由此引发的洪涝灾害、地质灾害、生物灾害、森林火灾、草原火灾、道路结冰、雪阻、环境污染、疾病流行等衍生灾害"⟩
theorem rule_4d08e0b01843_2 (e : Review) :
    assess check_4d08e0b01843_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d08e0b01843_2.term = .yes ∧
      ((e.description check_4d08e0b01843_2.meaning = .yes ∧ e.usage check_4d08e0b01843_2.term = .no) ∨
       (e.description check_4d08e0b01843_2.meaning = .no ∧ e.usage check_4d08e0b01843_2.term = .yes)) :=
  conflict_iff check_4d08e0b01843_2 e
example : tests check_4d08e0b01843_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第三条（节选）　本条例所称畜禽，是指人工饲养的猪、牛、羊、鸡、鸭、鹅。
地方用语在完整释义下的个案归类
-/
def check_3ad135230c5a_3 : Rule :=
  ⟨"畜禽", "人工饲养的猪、牛、羊、鸡、鸭、鹅"⟩
theorem rule_3ad135230c5a_3 (e : Review) :
    assess check_3ad135230c5a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3ad135230c5a_3.term = .yes ∧
      ((e.description check_3ad135230c5a_3.meaning = .yes ∧ e.usage check_3ad135230c5a_3.term = .no) ∨
       (e.description check_3ad135230c5a_3.meaning = .no ∧ e.usage check_3ad135230c5a_3.term = .yes)) :=
  conflict_iff check_3ad135230c5a_3 e
example : tests check_3ad135230c5a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第五十四条（节选）　本条例所称公用企事业单位，是指为社会公众提供教育、卫生健康、供水、供电、供气、供热、电讯、生态环境、公共交通等公共产品和服务，直接关系公共利益的特定企业和事业单位。
地方用语在完整释义下的个案归类
-/
def check_2d20dc786b57_54 : Rule :=
  ⟨"公用企事业单位", "为社会公众提供教育、卫生健康、供水、供电、供气、供热、电讯、生态环境、公共交通等公共产品和服务，直接关系公共利益的特定企业和事业单位"⟩
theorem rule_2d20dc786b57_54 (e : Review) :
    assess check_2d20dc786b57_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2d20dc786b57_54.term = .yes ∧
      ((e.description check_2d20dc786b57_54.meaning = .yes ∧ e.usage check_2d20dc786b57_54.term = .no) ∨
       (e.description check_2d20dc786b57_54.meaning = .no ∧ e.usage check_2d20dc786b57_54.term = .yes)) :=
  conflict_iff check_2d20dc786b57_54 e
example : tests check_2d20dc786b57_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指用公众易于理解、接受和参与的方式，宣传科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地方用语在完整释义下的个案归类
-/
def check_5fb3084b58f7_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "用公众易于理解、接受和参与的方式，宣传科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动"⟩
theorem rule_5fb3084b58f7_2 (e : Review) :
    assess check_5fb3084b58f7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5fb3084b58f7_2.term = .yes ∧
      ((e.description check_5fb3084b58f7_2.meaning = .yes ∧ e.usage check_5fb3084b58f7_2.term = .no) ∨
       (e.description check_5fb3084b58f7_2.meaning = .no ∧ e.usage check_5fb3084b58f7_2.term = .yes)) :=
  conflict_iff check_5fb3084b58f7_2 e
example : tests check_5fb3084b58f7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_6ca64c738f2d_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_6ca64c738f2d_3 (e : Review) :
    assess check_6ca64c738f2d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ca64c738f2d_3.term = .yes ∧
      ((e.description check_6ca64c738f2d_3.meaning = .yes ∧ e.usage check_6ca64c738f2d_3.term = .no) ∨
       (e.description check_6ca64c738f2d_3.meaning = .no ∧ e.usage check_6ca64c738f2d_3.term = .yes)) :=
  conflict_iff check_6ca64c738f2d_3 e
example : tests check_6ca64c738f2d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
