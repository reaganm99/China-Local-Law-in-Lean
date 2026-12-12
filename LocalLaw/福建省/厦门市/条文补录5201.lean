import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十七条（节选）　转让享受减免税的进口物资应当按照国家有关规定补税，转让所获的款项仍应当用于相关的公益事业。
单类引用要求核对
-/
def check_0d49b7259674_17 : Rule :=
  ⟨"转让享受减免税的进口物资应当", "按照国家有关规定", .national, none, "补税，转让所获的款项仍应当用于相关的公益事业"⟩
theorem rule_0d49b7259674_17 (e : Evidence) :
    review check_0d49b7259674_17 e = .conforms ↔ aligned check_0d49b7259674_17 e :=
  aligned_iff check_0d49b7259674_17 e
example : tests check_0d49b7259674_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十五条（节选）　特定区域规划按照法律、法规的规定报批；
两类引用要求核对
-/
def check_480b70ef33e5_15 : Rule :=
  ⟨"特定区域规划", "按照法律、法规的规定", .laws, (some .regulations), "报批"⟩
theorem rule_480b70ef33e5_15 (e : Evidence) :
    review check_480b70ef33e5_15 e = .conforms ↔ aligned check_480b70ef33e5_15 e :=
  aligned_iff check_480b70ef33e5_15 e
example : tests check_480b70ef33e5_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十五条（节选）　市政工程设施建设实行保修制度，保修期限按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_18b1a9e58074_15 : Rule :=
  ⟨"市政工程设施建设实行保修制度，保修期限", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_18b1a9e58074_15 (e : Evidence) :
    review check_18b1a9e58074_15 e = .conforms ↔ aligned check_18b1a9e58074_15 e :=
  aligned_iff check_18b1a9e58074_15 e
example : tests check_18b1a9e58074_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第一条（节选）　为加强无居民海岛管理，保护无居民海岛自然资源和生态环境，促进无居民海岛的可持续利用，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_43da844c8fe7_1 : Rule :=
  ⟨"为加强无居民海岛管理，保护无居民海岛自然资源和生态环境，促进无居民海岛的可持续利用，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_43da844c8fe7_1 (e : Evidence) :
    review check_43da844c8fe7_1 e = .conforms ↔ aligned check_43da844c8fe7_1 e :=
  aligned_iff check_43da844c8fe7_1 e
example : tests check_43da844c8fe7_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第一条（节选）　为完善最低生活保障制度，保障城乡居民基本生活，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_1ae0a8d58382_1 : Rule :=
  ⟨"为完善最低生活保障制度，保障城乡居民基本生活，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_1ae0a8d58382_1 (e : Evidence) :
    review check_1ae0a8d58382_1 e = .conforms ↔ aligned check_1ae0a8d58382_1 e :=
  aligned_iff check_1ae0a8d58382_1 e
example : tests check_1ae0a8d58382_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第一条（节选）　为有效保护和合理利用砂、石、土资源，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_ec0c86a69adf_1 : Rule :=
  ⟨"为有效保护和合理利用砂、石、土资源，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_ec0c86a69adf_1 (e : Evidence) :
    review check_ec0c86a69adf_1 e = .conforms ↔ aligned check_ec0c86a69adf_1 e :=
  aligned_iff check_ec0c86a69adf_1 e
example : tests check_ec0c86a69adf_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第七条（节选）　市园林风景行政主管部门负责组织有关部门和专家，按照国家规定对风景名胜资源进行调查、评价。
单类引用要求核对
-/
def check_7f80dd1bf002_7 : Rule :=
  ⟨"市园林风景行政主管部门负责组织有关部门和专家，", "按照国家规定", .national, none, "对风景名胜资源进行调查、评价"⟩
theorem rule_7f80dd1bf002_7 (e : Evidence) :
    review check_7f80dd1bf002_7 e = .conforms ↔ aligned check_7f80dd1bf002_7 e :=
  aligned_iff check_7f80dd1bf002_7 e
example : tests check_7f80dd1bf002_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
