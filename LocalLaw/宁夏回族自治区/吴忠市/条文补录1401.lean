import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十一条（节选）　提出法规案，应当符合立法技术规范，
标准规范核对
-/
def check_de56739a2c3a_41 : Rule := ⟨.technical, "提出法规案，", "符合", "立法技术规范", []⟩
theorem rule_de56739a2c3a_41 (e : Evidence) :
    review check_de56739a2c3a_41 e = .unmet ↔ gap check_de56739a2c3a_41 e :=
  gap_iff check_de56739a2c3a_41 e
example : tests check_de56739a2c3a_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第四条（节选）　停车场的规划、建设、使用和管理等活动，应当遵循政府主导、社会共治、科学规划、便利高效的原则，
并列原则核对
-/
def check_566527715ce2_4 : Rule := ⟨.principles, "停车场的规划、建设、使用和管理等活动，", "遵循", "政府主导", ["社会共治", "科学规划", "便利高效"]⟩
theorem rule_566527715ce2_4 (e : Evidence) :
    review check_566527715ce2_4 e = .unmet ↔ gap check_566527715ce2_4 e :=
  gap_iff check_566527715ce2_4 e
example : tests check_566527715ce2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十三条（节选）　建设公共停车场应当符合国家及自治区规定的设计要求，
规定要求核对
-/
def check_566527715ce2_13 : Rule := ⟨.provisions, "建设公共停车场", "符合", "国家及自治区规定的设计要求", []⟩
theorem rule_566527715ce2_13 (e : Evidence) :
    review check_566527715ce2_13 e = .unmet ↔ gap check_566527715ce2_13 e :=
  gap_iff check_566527715ce2_13 e
example : tests check_566527715ce2_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十六条（节选）　生活垃圾应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_0ed34c737008_36 : Rule := ⟨.principles, "生活垃圾", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_0ed34c737008_36 (e : Evidence) :
    review check_0ed34c737008_36 e = .unmet ↔ gap check_0ed34c737008_36 e :=
  gap_iff check_0ed34c737008_36 e
example : tests check_0ed34c737008_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第九条（节选）　在村域内进行建设活动应当遵守村庄规划，
规划方案核对
-/
def check_d03d68c0bed9_9 : Rule := ⟨.planning, "在村域内进行建设活动", "遵守", "村庄规划", []⟩
theorem rule_d03d68c0bed9_9 (e : Evidence) :
    review check_d03d68c0bed9_9 e = .unmet ↔ gap check_d03d68c0bed9_9 e :=
  gap_iff check_d03d68c0bed9_9 e
example : tests check_d03d68c0bed9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十二条（节选）　红色文化遗址、引黄古灌区世界灌溉工程遗产、文物古迹、古树名木以及受保护建筑物等的规划保护和开发利用，应当遵守法律、法规的规定。
规定要求核对
-/
def check_d03d68c0bed9_32 : Rule := ⟨.provisions, "红色文化遗址、引黄古灌区世界灌溉工程遗产、文物古迹、古树名木以及受保护建筑物等的规划保护和开发利用，", "遵守", "法律、法规的规定", []⟩
theorem rule_d03d68c0bed9_32 (e : Evidence) :
    review check_d03d68c0bed9_32 e = .unmet ↔ gap check_d03d68c0bed9_32 e :=
  gap_iff check_d03d68c0bed9_32 e
example : tests check_d03d68c0bed9_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四十二条（节选）　村民建造住宅以及附属设施应当执行建筑施工安全规范，
规定要求核对
-/
def check_d03d68c0bed9_42 : Rule := ⟨.provisions, "村民建造住宅以及附属设施", "执行", "建筑施工安全规范", []⟩
theorem rule_d03d68c0bed9_42 (e : Evidence) :
    review check_d03d68c0bed9_42 e = .unmet ↔ gap check_d03d68c0bed9_42 e :=
  gap_iff check_d03d68c0bed9_42 e
example : tests check_d03d68c0bed9_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第三条（节选）　清水河流域协同保护应当坚持生态优先、综合治理、因地制宜、协同推进的原则。
并列原则核对
-/
def check_53c37b4b4f46_3 : Rule := ⟨.principles, "清水河流域协同保护", "坚持", "生态优先", ["综合治理", "因地制宜", "协同推进"]⟩
theorem rule_53c37b4b4f46_3 (e : Evidence) :
    review check_53c37b4b4f46_3 e = .unmet ↔ gap check_53c37b4b4f46_3 e :=
  gap_iff check_53c37b4b4f46_3 e
example : tests check_53c37b4b4f46_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
