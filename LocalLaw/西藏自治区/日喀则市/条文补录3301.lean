import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第二十五条（节选）　对违反本条例规定的其他行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_fc4cb7b49f83_25 : Rule := ⟨"对违反本条例规定的其他行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_fc4cb7b49f83_25 (e : Evidence) :
    review check_fc4cb7b49f83_25 e = .refer ↔ directs check_fc4cb7b49f83_25 e :=
  refer_iff check_fc4cb7b49f83_25 e
example : tests check_fc4cb7b49f83_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第六十三条（节选）　对违反本条例规定的其他行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_0ad143170747_63 : Rule := ⟨"对违反本条例规定的其他行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_0ad143170747_63 (e : Evidence) :
    review check_0ad143170747_63 e = .refer ↔ directs check_0ad143170747_63 e :=
  refer_iff check_0ad143170747_63 e
example : tests check_0ad143170747_63 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第十五条（节选）　违反本规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_59fb2faa2dd2_15 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_59fb2faa2dd2_15 (e : Evidence) :
    review check_59fb2faa2dd2_15 e = .refer ↔ directs check_59fb2faa2dd2_15 e :=
  refer_iff check_59fb2faa2dd2_15 e
example : tests check_59fb2faa2dd2_15 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1dd3474418d0_62 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1dd3474418d0_62 (e : Evidence) :
    review check_1dd3474418d0_62 e = .refer ↔ directs check_1dd3474418d0_62 e :=
  refer_iff check_1dd3474418d0_62 e
example : tests check_1dd3474418d0_62 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ce05725505c1_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ce05725505c1_36 (e : Evidence) :
    review check_ce05725505c1_36 e = .refer ↔ directs check_ce05725505c1_36 e :=
  refer_iff check_ce05725505c1_36 e
example : tests check_ce05725505c1_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第三十五条（节选）　对违反本条例规定的其他行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_923ae85274b8_35 : Rule := ⟨"对违反本条例规定的其他行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_923ae85274b8_35 (e : Evidence) :
    review check_923ae85274b8_35 e = .refer ↔ directs check_923ae85274b8_35 e :=
  refer_iff check_923ae85274b8_35 e
example : tests check_923ae85274b8_35 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_70d7f58dc077_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_70d7f58dc077_27 (e : Evidence) :
    review check_70d7f58dc077_27 e = .refer ↔ directs check_70d7f58dc077_27 e :=
  refer_iff check_70d7f58dc077_27 e
example : tests check_70d7f58dc077_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b6f896f333dd_42 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b6f896f333dd_42 (e : Evidence) :
    review check_b6f896f333dd_42 e = .refer ↔ directs check_b6f896f333dd_42 e :=
  refer_iff check_b6f896f333dd_42 e
example : tests check_b6f896f333dd_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第四十八条（节选）　对违反本条例规定的其他行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9595ac088bfd_48 : Rule := ⟨"对违反本条例规定的其他行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_9595ac088bfd_48 (e : Evidence) :
    review check_9595ac088bfd_48 e = .refer ↔ directs check_9595ac088bfd_48 e :=
  refer_iff check_9595ac088bfd_48 e
example : tests check_9595ac088bfd_48 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9213a3460b02_19 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9213a3460b02_19 (e : Evidence) :
    review check_9213a3460b02_19 e = .refer ↔ directs check_9213a3460b02_19 e :=
  refer_iff check_9213a3460b02_19 e
example : tests check_9213a3460b02_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_42c965811658_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_42c965811658_36 (e : Evidence) :
    review check_42c965811658_36 e = .refer ↔ directs check_42c965811658_36 e :=
  refer_iff check_42c965811658_36 e
example : tests check_42c965811658_36 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
