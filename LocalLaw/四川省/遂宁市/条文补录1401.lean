import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十三条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_2b25cd94db11_63 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_2b25cd94db11_63 (e : Evidence) :
    review check_2b25cd94db11_63 e = .unmet ↔ gap check_2b25cd94db11_63 e :=
  gap_iff check_2b25cd94db11_63 e
example : tests check_2b25cd94db11_63 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第十七条（节选）　智能化建设与应用应当遵循安全可靠、便捷适老的原则，
并列原则核对
-/
def check_5c7da169b3a0_17 : Rule := ⟨.principles, "智能化建设与应用", "遵循", "安全可靠", ["便捷适老"]⟩
theorem rule_5c7da169b3a0_17 (e : Evidence) :
    review check_5c7da169b3a0_17 e = .unmet ↔ gap check_5c7da169b3a0_17 e :=
  gap_iff check_5c7da169b3a0_17 e
example : tests check_5c7da169b3a0_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第十条（节选）　道路停车泊位的施划应当符合国家有关标准、技术规范和城市管理的相关规定，
规定要求核对
-/
def check_fe72df39421f_10 : Rule := ⟨.provisions, "道路停车泊位的施划", "符合", "国家有关标准、技术规范和城市管理的相关规定", []⟩
theorem rule_fe72df39421f_10 (e : Evidence) :
    review check_fe72df39421f_10 e = .unmet ↔ gap check_fe72df39421f_10 e :=
  gap_iff check_fe72df39421f_10 e
example : tests check_fe72df39421f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十八条（节选）　店招店牌的设置应当符合相关技术规范。
标准规范核对
-/
def check_7a4e2b8569ae_28 : Rule := ⟨.technical, "店招店牌的设置", "符合", "相关技术规范", []⟩
theorem rule_7a4e2b8569ae_28 (e : Evidence) :
    review check_7a4e2b8569ae_28 e = .unmet ↔ gap check_7a4e2b8569ae_28 e :=
  gap_iff check_7a4e2b8569ae_28 e
example : tests check_7a4e2b8569ae_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三条（节选）　物业管理应当遵循权责一致、诚实信用、公开透明、质价相符的原则。
并列原则核对
-/
def check_8fcc0df56b5b_3 : Rule := ⟨.principles, "物业管理", "遵循", "权责一致", ["诚实信用", "公开透明", "质价相符"]⟩
theorem rule_8fcc0df56b5b_3 (e : Evidence) :
    review check_8fcc0df56b5b_3 e = .unmet ↔ gap check_8fcc0df56b5b_3 e :=
  gap_iff check_8fcc0df56b5b_3 e
example : tests check_8fcc0df56b5b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十四条（节选）　上述从业人员应当遵守物业服务区域关于出入登记、作业时间、通行路线、车辆停靠区域等管理规定。
规定要求核对
-/
def check_8fcc0df56b5b_34 : Rule := ⟨.provisions, "上述从业人员", "遵守", "物业服务区域关于出入登记、作业时间、通行路线、车辆停靠区域等管理规定", []⟩
theorem rule_8fcc0df56b5b_34 (e : Evidence) :
    review check_8fcc0df56b5b_34 e = .unmet ↔ gap check_8fcc0df56b5b_34 e :=
  gap_iff check_8fcc0df56b5b_34 e
example : tests check_8fcc0df56b5b_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十三条（节选）　观音湖保护范围内的文化、旅游、体育等开发项目，应当符合规划、环保、安全等方面的要求。
规定要求核对
-/
def check_9e0923b58264_13 : Rule := ⟨.provisions, "观音湖保护范围内的文化、旅游、体育等开发项目，", "符合", "规划、环保、安全等方面的要求", []⟩
theorem rule_9e0923b58264_13 (e : Evidence) :
    review check_9e0923b58264_13 e = .unmet ↔ gap check_9e0923b58264_13 e :=
  gap_iff check_9e0923b58264_13 e
example : tests check_9e0923b58264_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十四条（节选）　船舶使用的燃料应当符合有关法律法规和标准要求，
规定要求核对
-/
def check_9e0923b58264_24 : Rule := ⟨.provisions, "船舶使用的燃料", "符合", "有关法律法规和标准要求", []⟩
theorem rule_9e0923b58264_24 (e : Evidence) :
    review check_9e0923b58264_24 e = .unmet ↔ gap check_9e0923b58264_24 e :=
  gap_iff check_9e0923b58264_24 e
example : tests check_9e0923b58264_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三条（节选）　集中式饮用水水源保护应当遵循统筹协调、保护优先、科学规划、系统治理的原则。
并列原则核对
-/
def check_8b097fe53623_3 : Rule := ⟨.principles, "集中式饮用水水源保护", "遵循", "统筹协调", ["保护优先", "科学规划", "系统治理"]⟩
theorem rule_8b097fe53623_3 (e : Evidence) :
    review check_8b097fe53623_3 e = .unmet ↔ gap check_8b097fe53623_3 e :=
  gap_iff check_8b097fe53623_3 e
example : tests check_8b097fe53623_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
