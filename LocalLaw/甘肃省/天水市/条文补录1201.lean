import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十五条（节选）　立法建议项目应当向社会公开征集。
社会公开
-/
def check_ff11cf0aafc1_15 : Rule := ⟨.publicNotice, "立法建议项目", "向社会", "公开征集"⟩
theorem rule_ff11cf0aafc1_15 (e : Evidence) :
    review check_ff11cf0aafc1_15 e = .complete ↔ fulfilled check_ff11cf0aafc1_15 e :=
  complete_iff check_ff11cf0aafc1_15 e
example : tests check_ff11cf0aafc1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第二十七条（节选）　经农业农村（畜牧兽医）部门确认患有狂犬病的犬只，应当按照有关规定进行扑杀和无害化处理，
依指定依据办理
-/
def check_00d8551127d1_27 : Rule := ⟨.basis, "经农业农村（畜牧兽医）部门确认患有狂犬病的犬只，", "按照有关规定", "进行扑杀和无害化处理"⟩
theorem rule_00d8551127d1_27 (e : Evidence) :
    review check_00d8551127d1_27 e = .complete ↔ fulfilled check_00d8551127d1_27 e :=
  complete_iff check_00d8551127d1_27 e
example : tests check_00d8551127d1_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十三条（节选）　建设单位在施工前应当会同施工单位提出避让方案，
会同办理
-/
def check_218e73942c8d_13 : Rule := ⟨.joint, "建设单位在施工前", "会同施工单位", "提出避让方案"⟩
theorem rule_218e73942c8d_13 (e : Evidence) :
    review check_218e73942c8d_13 e = .complete ↔ fulfilled check_218e73942c8d_13 e :=
  complete_iff check_218e73942c8d_13 e
example : tests check_218e73942c8d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十八条（节选）　对危害大地湾遗址安全、破坏大地湾遗址不可移动文物历史风貌的建筑物、构筑物，秦安县人民政府应当及时调查处理；
及时办理
-/
def check_a1631e0166f2_18 : Rule := ⟨.time, "对危害大地湾遗址安全、破坏大地湾遗址不可移动文物历史风貌的建筑物、构筑物，秦安县人民政府", "及时", "调查处理"⟩
theorem rule_a1631e0166f2_18 (e : Evidence) :
    review check_a1631e0166f2_18 e = .complete ↔ fulfilled check_a1631e0166f2_18 e :=
  complete_iff check_a1631e0166f2_18 e
example : tests check_a1631e0166f2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十九条（节选）　海绵城市设施移交后应当及时确定运营维护单位。
及时办理
-/
def check_3391d8373615_19 : Rule := ⟨.time, "海绵城市设施移交后", "及时", "确定运营维护单位"⟩
theorem rule_3391d8373615_19 (e : Evidence) :
    review check_3391d8373615_19 e = .complete ↔ fulfilled check_3391d8373615_19 e :=
  complete_iff check_3391d8373615_19 e
example : tests check_3391d8373615_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十一条（节选）　市、县（区）人民政府对渭河流域内发生的重大生态环境事件，应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_0deb042d1e21_11 : Rule := ⟨.time, "市、县（区）人民政府对渭河流域内发生的重大生态环境事件，", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_0deb042d1e21_11 (e : Evidence) :
    review check_0deb042d1e21_11 e = .complete ↔ fulfilled check_0deb042d1e21_11 e :=
  complete_iff check_0deb042d1e21_11 e
example : tests check_0deb042d1e21_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十三条（节选）　鼓励单位和个人依法举报、控告破坏渭河流域生态保护和高质量发展的违法行为，接受举报、控告的部门应当及时受理、依法处理。
及时办理
-/
def check_0deb042d1e21_13 : Rule := ⟨.time, "鼓励单位和个人依法举报、控告破坏渭河流域生态保护和高质量发展的违法行为，接受举报、控告的部门", "及时", "受理、依法处理"⟩
theorem rule_0deb042d1e21_13 (e : Evidence) :
    review check_0deb042d1e21_13 e = .complete ↔ fulfilled check_0deb042d1e21_13 e :=
  complete_iff check_0deb042d1e21_13 e
example : tests check_0deb042d1e21_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十五条（节选）　市、县（区）人民政府有关部门应当定期调查评价地下水资源状况，
周期办理
-/
def check_0deb042d1e21_35 : Rule := ⟨.period, "市、县（区）人民政府有关部门", "定期", "调查评价地下水资源状况"⟩
theorem rule_0deb042d1e21_35 (e : Evidence) :
    review check_0deb042d1e21_35 e = .complete ↔ fulfilled check_0deb042d1e21_35 e :=
  complete_iff check_0deb042d1e21_35 e
example : tests check_0deb042d1e21_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
