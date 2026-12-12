import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第六条（节选）　任何单位和个人有权对破坏绿化以及绿化设施的行为进行劝阻、制止、投诉和举报。
主体权利行使
-/
def check_e36e2f459f74_6 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏绿化以及绿化设施的行为进行劝阻、制止、投诉和举报"⟩
theorem rule_e36e2f459f74_6 (x : Request) :
    basis check_e36e2f459f74_6 x = .entitled ↔ established check_e36e2f459f74_6 x :=
  basis_iff check_e36e2f459f74_6 x
example : tests check_e36e2f459f74_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十三条（节选）　村（居）民委员会可以设立集体经济实体对传统村落进行合理开发利用。
主体许可行为
-/
def check_7e4f1afb9755_33 : Rule := ⟨.may, none, some "村（居）民委员会", "设立集体经济实体对传统村落进行合理开发利用"⟩
theorem rule_7e4f1afb9755_33 (x : Request) :
    basis check_7e4f1afb9755_33 x = .allowed ↔ established check_7e4f1afb9755_33 x :=
  basis_iff check_7e4f1afb9755_33 x
example : tests check_7e4f1afb9755_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十二条（节选）　市、区人民政府可以通过政策引导、费用减免、资金补助等方式吸引社会资本投入历史文化街区的保护利用。
主体许可行为
-/
def check_c2d1111a3d47_32 : Rule := ⟨.may, none, some "市、区人民政府", "通过政策引导、费用减免、资金补助等方式吸引社会资本投入历史文化街区的保护利用"⟩
theorem rule_c2d1111a3d47_32 (x : Request) :
    basis check_c2d1111a3d47_32 x = .allowed ↔ established check_c2d1111a3d47_32 x :=
  basis_iff check_c2d1111a3d47_32 x
example : tests check_c2d1111a3d47_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第九条（节选）　任何公民、法人和其他组织有权制止、举报和投诉违法违规开采、污染等破坏坭兴陶土资源的行为。
主体权利行使
-/
def check_5dae1cc927b7_9 : Rule := ⟨.right, none, some "任何公民、法人和其他组织", "制止、举报和投诉违法违规开采、污染等破坏坭兴陶土资源的行为"⟩
theorem rule_5dae1cc927b7_9 (x : Request) :
    basis check_5dae1cc927b7_9 x = .entitled ↔ established check_5dae1cc927b7_9 x :=
  basis_iff check_5dae1cc927b7_9 x
example : tests check_5dae1cc927b7_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第七条（节选）　任何单位和个人有权制止、劝阻、投诉和举报损害、破坏市容和环境卫生的行为。
主体权利行使
-/
def check_b837ab368e97_7 : Rule := ⟨.right, none, some "任何单位和个人", "制止、劝阻、投诉和举报损害、破坏市容和环境卫生的行为"⟩
theorem rule_b837ab368e97_7 (x : Request) :
    basis check_b837ab368e97_7 x = .entitled ↔ established check_b837ab368e97_7 x :=
  basis_iff check_b837ab368e97_7 x
example : tests check_b837ab368e97_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十四条（节选）　地方性法规实施后，有关的专门委员会、常务委员会有关工作机构可以组织对地方性法规中制度设定的科学性、有关规定执行的可操作性和有效性等方面进行立法后评估。
条件许可行为
-/
def check_43791976b6d3_64 : Rule := ⟨.may, some "地方性法规实施后", some "有关的专门委员会、常务委员会有关工作机构", "组织对地方性法规中制度设定的科学性、有关规定执行的可操作性和有效性等方面进行立法后评估"⟩
theorem rule_43791976b6d3_64 (x : Request) :
    basis check_43791976b6d3_64 x = .allowed ↔ established check_43791976b6d3_64 x :=
  basis_iff check_43791976b6d3_64 x
example : tests check_43791976b6d3_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
