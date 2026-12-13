import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十九条（节选）　表决其他事项，审议时无异议的可以对同一任免案提请任免的人员合并进行表决，有异议的可以对有异议的人员单独进行表决。
同句分段核对可选行为与可选行为
-/
def check_95b0e28bf0f0_19 : Rule :=
  ⟨⟨"表决其他事项，审议时无异议的", .option, "对同一任免案提请任免的人员合并进行表决"⟩, ⟨"有异议的", .option, "对有异议的人员单独进行表决"⟩⟩
theorem rule_95b0e28bf0f0_19 (a b : Evidence) :
    review check_95b0e28bf0f0_19 a b =
      (interpret check_95b0e28bf0f0_19.first.mode .yes, interpret check_95b0e28bf0f0_19.second.mode .yes) ↔
      (a.applies check_95b0e28bf0f0_19.first = .yes ∧ a.occurrence check_95b0e28bf0f0_19.first = .yes) ∧
      (b.applies check_95b0e28bf0f0_19.second = .yes ∧ b.occurrence check_95b0e28bf0f0_19.second = .yes) :=
  review_iff check_95b0e28bf0f0_19 a b
example : tests check_95b0e28bf0f0_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十七条（节选）　任免案、撤职案一般应当逐人表决，根据情况也可以合并表决。
同句分段核对义务与可选行为
-/
def check_69b9fa6a7fff_47 : Rule :=
  ⟨⟨"任免案、撤职案一般", .duty, "逐人表决"⟩, ⟨"根据情况也", .option, "合并表决"⟩⟩
theorem rule_69b9fa6a7fff_47 (a b : Evidence) :
    review check_69b9fa6a7fff_47 a b =
      (interpret check_69b9fa6a7fff_47.first.mode .yes, interpret check_69b9fa6a7fff_47.second.mode .yes) ↔
      (a.applies check_69b9fa6a7fff_47.first = .yes ∧ a.occurrence check_69b9fa6a7fff_47.first = .yes) ∧
      (b.applies check_69b9fa6a7fff_47.second = .yes ∧ b.occurrence check_69b9fa6a7fff_47.second = .yes) :=
  review_iff check_69b9fa6a7fff_47 a b
example : tests check_69b9fa6a7fff_47 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十八条（节选）　代表联名或者代表团提出的议案应当有案由、案据和方案，提出的法规案应当附法规草案文本和说明。
同句分段核对义务与义务
-/
def check_0c0e9e376f6f_28 : Rule :=
  ⟨⟨"代表联名或者代表团提出的议案", .duty, "有案由、案据和方案"⟩, ⟨"提出的法规案", .duty, "附法规草案文本和说明"⟩⟩
theorem rule_0c0e9e376f6f_28 (a b : Evidence) :
    review check_0c0e9e376f6f_28 a b =
      (interpret check_0c0e9e376f6f_28.first.mode .yes, interpret check_0c0e9e376f6f_28.second.mode .yes) ↔
      (a.applies check_0c0e9e376f6f_28.first = .yes ∧ a.occurrence check_0c0e9e376f6f_28.first = .yes) ∧
      (b.applies check_0c0e9e376f6f_28.second = .yes ∧ b.occurrence check_0c0e9e376f6f_28.second = .yes) :=
  review_iff check_0c0e9e376f6f_28 a b
example : tests check_0c0e9e376f6f_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第十六条（节选）　市或者区人民政府、监察委员会、人民法院、人民检察院认为属于本级人民代表大会常务委员会备案范围的规范性文件有本条例第十四条所列情形之一的，可以书面提出审查要求；区人民代表大会常务委员会认为属于市人民代表大会常务委员会备案范围的规范性文件有本条例第十四条所列情形之一的，可以向市人民代表大会常务委员会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_7b82e8237dfb_16 : Rule :=
  ⟨⟨"市或者区人民政府、监察委员会、人民法院、人民检察院认为属于本级人民代表大会常务委员会备案范围的规范性文件有本条例第十四条所列情形之一的，", .option, "书面提出审查要求"⟩, ⟨"区人民代表大会常务委员会认为属于市人民代表大会常务委员会备案范围的规范性文件有本条例第十四条所列情形之一的，", .option, "向市人民代表大会常务委员会书面提出审查要求"⟩⟩
theorem rule_7b82e8237dfb_16 (a b : Evidence) :
    review check_7b82e8237dfb_16 a b =
      (interpret check_7b82e8237dfb_16.first.mode .yes, interpret check_7b82e8237dfb_16.second.mode .yes) ↔
      (a.applies check_7b82e8237dfb_16.first = .yes ∧ a.occurrence check_7b82e8237dfb_16.first = .yes) ∧
      (b.applies check_7b82e8237dfb_16.second = .yes ∧ b.occurrence check_7b82e8237dfb_16.second = .yes) :=
  review_iff check_7b82e8237dfb_16 a b
example : tests check_7b82e8237dfb_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
