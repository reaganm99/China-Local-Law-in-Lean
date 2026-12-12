import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_249386732b22_30 : Rule := ⟨"249386732b22_30", .criminal, "构成犯罪的"⟩
theorem rule_249386732b22_30 (x : Evidence) :
    review check_249386732b22_30 x = .criminal ↔ supported check_249386732b22_30 x :=
  supported_iff check_249386732b22_30 x
example : tests check_249386732b22_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_249386732b22_31 : Rule := ⟨"249386732b22_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_249386732b22_31 (x : Evidence) :
    review check_249386732b22_31 x = .follow ↔ supported check_249386732b22_31 x :=
  supported_iff check_249386732b22_31 x
example : tests check_249386732b22_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9f1e2a64f0d_24 : Rule := ⟨"f9f1e2a64f0d_24", .criminal, "构成犯罪的"⟩
theorem rule_f9f1e2a64f0d_24 (x : Evidence) :
    review check_f9f1e2a64f0d_24 x = .criminal ↔ supported check_f9f1e2a64f0d_24 x :=
  supported_iff check_f9f1e2a64f0d_24 x
example : tests check_f9f1e2a64f0d_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f9f1e2a64f0d_25 : Rule := ⟨"f9f1e2a64f0d_25", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_f9f1e2a64f0d_25 (x : Evidence) :
    review check_f9f1e2a64f0d_25 x = .follow ↔ supported check_f9f1e2a64f0d_25 x :=
  supported_iff check_f9f1e2a64f0d_25 x
example : tests check_f9f1e2a64f0d_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14725648f1b8_27 : Rule := ⟨"14725648f1b8_27", .criminal, "构成犯罪的"⟩
theorem rule_14725648f1b8_27 (x : Evidence) :
    review check_14725648f1b8_27 x = .criminal ↔ supported check_14725648f1b8_27 x :=
  supported_iff check_14725648f1b8_27 x
example : tests check_14725648f1b8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_14725648f1b8_28 : Rule := ⟨"14725648f1b8_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_14725648f1b8_28 (x : Evidence) :
    review check_14725648f1b8_28 x = .follow ↔ supported check_14725648f1b8_28 x :=
  supported_iff check_14725648f1b8_28 x
example : tests check_14725648f1b8_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_82213b7c4ea9_38 : Rule := ⟨"82213b7c4ea9_38", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_82213b7c4ea9_38 (x : Evidence) :
    review check_82213b7c4ea9_38 x = .follow ↔ supported check_82213b7c4ea9_38 x :=
  supported_iff check_82213b7c4ea9_38 x
example : tests check_82213b7c4ea9_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82213b7c4ea9_46 : Rule := ⟨"82213b7c4ea9_46", .criminal, "构成犯罪的"⟩
theorem rule_82213b7c4ea9_46 (x : Evidence) :
    review check_82213b7c4ea9_46 x = .criminal ↔ supported check_82213b7c4ea9_46 x :=
  supported_iff check_82213b7c4ea9_46 x
example : tests check_82213b7c4ea9_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6706978b09b5_44 : Rule := ⟨"6706978b09b5_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_6706978b09b5_44 (x : Evidence) :
    review check_6706978b09b5_44 x = .follow ↔ supported check_6706978b09b5_44 x :=
  supported_iff check_6706978b09b5_44 x
example : tests check_6706978b09b5_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6706978b09b5_48 : Rule := ⟨"6706978b09b5_48", .criminal, "构成犯罪的"⟩
theorem rule_6706978b09b5_48 (x : Evidence) :
    review check_6706978b09b5_48 x = .criminal ↔ supported check_6706978b09b5_48 x :=
  supported_iff check_6706978b09b5_48 x
example : tests check_6706978b09b5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_5af196fa6a08_35 : Rule := ⟨"5af196fa6a08_35", .criminal, "构成犯罪的"⟩
theorem rule_5af196fa6a08_35 (x : Evidence) :
    review check_5af196fa6a08_35 x = .criminal ↔ supported check_5af196fa6a08_35 x :=
  supported_iff check_5af196fa6a08_35 x
example : tests check_5af196fa6a08_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5af196fa6a08_36 : Rule := ⟨"5af196fa6a08_36", .criminal, "构成犯罪的"⟩
theorem rule_5af196fa6a08_36 (x : Evidence) :
    review check_5af196fa6a08_36 x = .criminal ↔ supported check_5af196fa6a08_36 x :=
  supported_iff check_5af196fa6a08_36 x
example : tests check_5af196fa6a08_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5af196fa6a08_37 : Rule := ⟨"5af196fa6a08_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5af196fa6a08_37 (x : Evidence) :
    review check_5af196fa6a08_37 x = .follow ↔ supported check_5af196fa6a08_37 x :=
  supported_iff check_5af196fa6a08_37 x
example : tests check_5af196fa6a08_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f33dbecf7bf_33 : Rule := ⟨"1f33dbecf7bf_33", .criminal, "构成犯罪的"⟩
theorem rule_1f33dbecf7bf_33 (x : Evidence) :
    review check_1f33dbecf7bf_33 x = .criminal ↔ supported check_1f33dbecf7bf_33 x :=
  supported_iff check_1f33dbecf7bf_33 x
example : tests check_1f33dbecf7bf_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dfe6c882ef56_36 : Rule := ⟨"dfe6c882ef56_36", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_dfe6c882ef56_36 (x : Evidence) :
    review check_dfe6c882ef56_36 x = .follow ↔ supported check_dfe6c882ef56_36 x :=
  supported_iff check_dfe6c882ef56_36 x
example : tests check_dfe6c882ef56_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfe6c882ef56_41 : Rule := ⟨"dfe6c882ef56_41", .criminal, "构成犯罪的"⟩
theorem rule_dfe6c882ef56_41 (x : Evidence) :
    review check_dfe6c882ef56_41 x = .criminal ↔ supported check_dfe6c882ef56_41 x :=
  supported_iff check_dfe6c882ef56_41 x
example : tests check_dfe6c882ef56_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15acfa3d6f96_27 : Rule := ⟨"15acfa3d6f96_27", .criminal, "构成犯罪的"⟩
theorem rule_15acfa3d6f96_27 (x : Evidence) :
    review check_15acfa3d6f96_27 x = .criminal ↔ supported check_15acfa3d6f96_27 x :=
  supported_iff check_15acfa3d6f96_27 x
example : tests check_15acfa3d6f96_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2667b19caf67_31 : Rule := ⟨"2667b19caf67_31", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_2667b19caf67_31 (x : Evidence) :
    review check_2667b19caf67_31 x = .follow ↔ supported check_2667b19caf67_31 x :=
  supported_iff check_2667b19caf67_31 x
example : tests check_2667b19caf67_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_481235dcac19_29 : Rule := ⟨"481235dcac19_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_481235dcac19_29 (x : Evidence) :
    review check_481235dcac19_29 x = .follow ↔ supported check_481235dcac19_29 x :=
  supported_iff check_481235dcac19_29 x
example : tests check_481235dcac19_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_481235dcac19_31 : Rule := ⟨"481235dcac19_31", .criminal, "构成犯罪的"⟩
theorem rule_481235dcac19_31 (x : Evidence) :
    review check_481235dcac19_31 x = .criminal ↔ supported check_481235dcac19_31 x :=
  supported_iff check_481235dcac19_31 x
example : tests check_481235dcac19_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3e40b26f7a9_25 : Rule := ⟨"c3e40b26f7a9_25", .criminal, "构成犯罪的"⟩
theorem rule_c3e40b26f7a9_25 (x : Evidence) :
    review check_c3e40b26f7a9_25 x = .criminal ↔ supported check_c3e40b26f7a9_25 x :=
  supported_iff check_c3e40b26f7a9_25 x
example : tests check_c3e40b26f7a9_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3e40b26f7a9_28 : Rule := ⟨"c3e40b26f7a9_28", .criminal, "构成犯罪的"⟩
theorem rule_c3e40b26f7a9_28 (x : Evidence) :
    review check_c3e40b26f7a9_28 x = .criminal ↔ supported check_c3e40b26f7a9_28 x :=
  supported_iff check_c3e40b26f7a9_28 x
example : tests check_c3e40b26f7a9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_c3e40b26f7a9_29 : Rule := ⟨"c3e40b26f7a9_29", .regulations, "违反本条例规定的其他行为，法律、法规有法律责任规定的"⟩
theorem rule_c3e40b26f7a9_29 (x : Evidence) :
    review check_c3e40b26f7a9_29 x = .follow ↔ supported check_c3e40b26f7a9_29 x :=
  supported_iff check_c3e40b26f7a9_29 x
example : tests check_c3e40b26f7a9_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
