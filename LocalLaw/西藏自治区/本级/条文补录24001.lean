import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十六条（节选）　本条例所称民用机场电磁环境保护区域，是指为保障民用航空无线电台（站）正常工作，按照国家相关行业标准或者技术规范划定的，用以防止非民用航空使用的各类无线电、非无线电设备等对民用航空无线电台和民用机场飞行区电磁环境产生干扰的地域和空间范围。
地方文件明列术语与完整释义
-/
def check_655d09f74285_46 : Rule :=
  ⟨"民用机场电磁环境保护区域", "为保障民用航空无线电台（站）正常工作，按照国家相关行业标准或者技术规范划定的，用以防止非民用航空使用的各类无线电、非无线电设备等对民用航空无线电台和民用机场飞行区电磁环境产生干扰的地域和空间范围"⟩
theorem rule_655d09f74285_46 (e : Review) :
    assess check_655d09f74285_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_655d09f74285_46.term = .yes ∧
      ((e.description check_655d09f74285_46.meaning = .yes ∧ e.usage check_655d09f74285_46.term = .no) ∨
       (e.description check_655d09f74285_46.meaning = .no ∧ e.usage check_655d09f74285_46.term = .yes)) :=
  conflict_iff check_655d09f74285_46 e
example : tests check_655d09f74285_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十六条（节选）　本条例所称机场设施设备，是指为确保民用机场正常运行，修建或者设置于机场内外的民航空中交通管理设施设备，目视助航设施设备，消防设施设备，机场供油、供电、供水、供气设施设备等。
地方文件明列术语与完整释义
-/
def check_655d09f74285_56 : Rule :=
  ⟨"机场设施设备", "为确保民用机场正常运行，修建或者设置于机场内外的民航空中交通管理设施设备，目视助航设施设备，消防设施设备，机场供油、供电、供水、供气设施设备等"⟩
theorem rule_655d09f74285_56 (e : Review) :
    assess check_655d09f74285_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_655d09f74285_56.term = .yes ∧
      ((e.description check_655d09f74285_56.meaning = .yes ∧ e.usage check_655d09f74285_56.term = .no) ∨
       (e.description check_655d09f74285_56.meaning = .no ∧ e.usage check_655d09f74285_56.term = .yes)) :=
  conflict_iff check_655d09f74285_56 e
example : tests check_655d09f74285_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二十九条（节选）　本条例所称防雷工程，是指通过勘查设计和安装雷电防护装置形成的雷电灾害防御工程实体。
地方文件明列术语与完整释义
-/
def check_67c3ed3cee5e_29 : Rule :=
  ⟨"防雷工程", "通过勘查设计和安装雷电防护装置形成的雷电灾害防御工程实体"⟩
theorem rule_67c3ed3cee5e_29 (e : Review) :
    assess check_67c3ed3cee5e_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67c3ed3cee5e_29.term = .yes ∧
      ((e.description check_67c3ed3cee5e_29.meaning = .yes ∧ e.usage check_67c3ed3cee5e_29.term = .no) ∨
       (e.description check_67c3ed3cee5e_29.meaning = .no ∧ e.usage check_67c3ed3cee5e_29.term = .yes)) :=
  conflict_iff check_67c3ed3cee5e_29 e
example : tests check_67c3ed3cee5e_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
