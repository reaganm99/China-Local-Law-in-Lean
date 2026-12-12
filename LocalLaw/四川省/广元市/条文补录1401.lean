import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十三条（节选）　剑门蜀道的利用应当遵循保护优先、合理适度、可持续的原则，
并列原则核对
-/
def check_d683bfa29475_23 : Rule := ⟨.principles, "剑门蜀道的利用", "遵循", "保护优先", ["合理适度", "可持续"]⟩
theorem rule_d683bfa29475_23 (e : Evidence) :
    review check_d683bfa29475_23 e = .unmet ↔ gap check_d683bfa29475_23 e :=
  gap_iff check_d683bfa29475_23 e
example : tests check_d683bfa29475_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第四条（节选）　城市园林绿化应当坚持生态优先、因地制宜、统一规划、共建共享的原则，
并列原则核对
-/
def check_861956b7227f_4 : Rule := ⟨.principles, "城市园林绿化", "坚持", "生态优先", ["因地制宜", "统一规划", "共建共享"]⟩
theorem rule_861956b7227f_4 (e : Evidence) :
    review check_861956b7227f_4 e = .unmet ↔ gap check_861956b7227f_4 e :=
  gap_iff check_861956b7227f_4 e
example : tests check_861956b7227f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十三条（节选）　生活垃圾卫生填埋场、堆肥场、生活垃圾焚烧（发电）厂、餐厨垃圾处理厂、有害垃圾贮存设施、大件垃圾拆解设施、可回收物分拣设施和建筑垃圾消纳场的设置应当符合国家标准和技术规范。
标准规范核对
-/
def check_76ff025e8a28_43 : Rule := ⟨.technical, "生活垃圾卫生填埋场、堆肥场、生活垃圾焚烧（发电）厂、餐厨垃圾处理厂、有害垃圾贮存设施、大件垃圾拆解设施、可回收物分拣设施和建筑垃圾消纳场的设置", "符合", "国家标准和技术规范", []⟩
theorem rule_76ff025e8a28_43 (e : Evidence) :
    review check_76ff025e8a28_43 e = .unmet ↔ gap check_76ff025e8a28_43 e :=
  gap_iff check_76ff025e8a28_43 e
example : tests check_76ff025e8a28_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第四条（节选）　湖区保护应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_4ee2f5f66ba0_4 : Rule := ⟨.principles, "湖区保护", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_4ee2f5f66ba0_4 (e : Evidence) :
    review check_4ee2f5f66ba0_4 e = .unmet ↔ gap check_4ee2f5f66ba0_4 e :=
  gap_iff check_4ee2f5f66ba0_4 e
example : tests check_4ee2f5f66ba0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第十一条（节选）　湖区保护、建设、利用应当遵循湖区总体规划，
规划方案核对
-/
def check_4ee2f5f66ba0_11 : Rule := ⟨.planning, "湖区保护、建设、利用", "遵循", "湖区总体规划", []⟩
theorem rule_4ee2f5f66ba0_11 (e : Evidence) :
    review check_4ee2f5f66ba0_11 e = .unmet ↔ gap check_4ee2f5f66ba0_11 e :=
  gap_iff check_4ee2f5f66ba0_11 e
example : tests check_4ee2f5f66ba0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十二条（节选）　在皇泽寺和千佛崖摩崖造像保护范围内开展参观游览、拍摄影视作品、举办大型活动以及开展文化旅游服务等经营活动，应当遵守皇泽寺和千佛崖摩崖造像保护管理的各项规定，
规定要求核对
-/
def check_c754e6bd564d_22 : Rule := ⟨.provisions, "在皇泽寺和千佛崖摩崖造像保护范围内开展参观游览、拍摄影视作品、举办大型活动以及开展文化旅游服务等经营活动，", "遵守", "皇泽寺和千佛崖摩崖造像保护管理的各项规定", []⟩
theorem rule_c754e6bd564d_22 (e : Evidence) :
    review check_c754e6bd564d_22 e = .unmet ↔ gap check_c754e6bd564d_22 e :=
  gap_iff check_c754e6bd564d_22 e
example : tests check_c754e6bd564d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
