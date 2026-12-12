import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2908e4d3bf54_37 : Rule := ⟨"2908e4d3bf54_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2908e4d3bf54_37 (x : Evidence) :
    review check_2908e4d3bf54_37 x = .follow ↔ supported check_2908e4d3bf54_37 x :=
  supported_iff check_2908e4d3bf54_37 x
example : tests check_2908e4d3bf54_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_82cd2ca53bbc_26 : Rule := ⟨"82cd2ca53bbc_26", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_82cd2ca53bbc_26 (x : Evidence) :
    review check_82cd2ca53bbc_26 x = .follow ↔ supported check_82cd2ca53bbc_26 x :=
  supported_iff check_82cd2ca53bbc_26 x
example : tests check_82cd2ca53bbc_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十八条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1f9db7944e8a_28 : Rule := ⟨"1f9db7944e8a_28", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_1f9db7944e8a_28 (x : Evidence) :
    review check_1f9db7944e8a_28 x = .follow ↔ supported check_1f9db7944e8a_28 x :=
  supported_iff check_1f9db7944e8a_28 x
example : tests check_1f9db7944e8a_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c95a34ffa890_25 : Rule := ⟨"c95a34ffa890_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c95a34ffa890_25 (x : Evidence) :
    review check_c95a34ffa890_25 x = .follow ↔ supported check_c95a34ffa890_25 x :=
  supported_iff check_c95a34ffa890_25 x
example : tests check_c95a34ffa890_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b1c99735ff53_34 : Rule := ⟨"b1c99735ff53_34", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b1c99735ff53_34 (x : Evidence) :
    review check_b1c99735ff53_34 x = .follow ↔ supported check_b1c99735ff53_34 x :=
  supported_iff check_b1c99735ff53_34 x
example : tests check_b1c99735ff53_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3fd96715f185_29 : Rule := ⟨"3fd96715f185_29", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_3fd96715f185_29 (x : Evidence) :
    review check_3fd96715f185_29 x = .follow ↔ supported check_3fd96715f185_29 x :=
  supported_iff check_3fd96715f185_29 x
example : tests check_3fd96715f185_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
