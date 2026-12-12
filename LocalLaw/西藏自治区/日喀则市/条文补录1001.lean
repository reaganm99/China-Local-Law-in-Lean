import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc4cb7b49f83_24 : Rule := ⟨"fc4cb7b49f83_24", .criminal, "构成犯罪的"⟩
theorem rule_fc4cb7b49f83_24 (x : Evidence) :
    review check_fc4cb7b49f83_24 x = .criminal ↔ supported check_fc4cb7b49f83_24 x :=
  supported_iff check_fc4cb7b49f83_24 x
example : tests check_fc4cb7b49f83_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ad143170747_62 : Rule := ⟨"0ad143170747_62", .criminal, "构成犯罪的"⟩
theorem rule_0ad143170747_62 (x : Evidence) :
    review check_0ad143170747_62 x = .criminal ↔ supported check_0ad143170747_62 x :=
  supported_iff check_0ad143170747_62 x
example : tests check_0ad143170747_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_923ae85274b8_33 : Rule := ⟨"923ae85274b8_33", .criminal, "构成犯罪的"⟩
theorem rule_923ae85274b8_33 (x : Evidence) :
    review check_923ae85274b8_33 x = .criminal ↔ supported check_923ae85274b8_33 x :=
  supported_iff check_923ae85274b8_33 x
example : tests check_923ae85274b8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9595ac088bfd_41 : Rule := ⟨"9595ac088bfd_41", .criminal, "构成犯罪的"⟩
theorem rule_9595ac088bfd_41 (x : Evidence) :
    review check_9595ac088bfd_41 x = .criminal ↔ supported check_9595ac088bfd_41 x :=
  supported_iff check_9595ac088bfd_41 x
example : tests check_9595ac088bfd_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9b3688ca4533_50 : Rule := ⟨"9b3688ca4533_50", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_9b3688ca4533_50 (x : Evidence) :
    review check_9b3688ca4533_50 x = .follow ↔ supported check_9b3688ca4533_50 x :=
  supported_iff check_9b3688ca4533_50 x
example : tests check_9b3688ca4533_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42c965811658_33 : Rule := ⟨"42c965811658_33", .criminal, "构成犯罪的"⟩
theorem rule_42c965811658_33 (x : Evidence) :
    review check_42c965811658_33 x = .criminal ↔ supported check_42c965811658_33 x :=
  supported_iff check_42c965811658_33 x
example : tests check_42c965811658_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42c965811658_35 : Rule := ⟨"42c965811658_35", .criminal, "构成犯罪的"⟩
theorem rule_42c965811658_35 (x : Evidence) :
    review check_42c965811658_35 x = .criminal ↔ supported check_42c965811658_35 x :=
  supported_iff check_42c965811658_35 x
example : tests check_42c965811658_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
