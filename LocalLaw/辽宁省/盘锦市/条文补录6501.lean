import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十八条（节选）　本条例规定的行政处罚，由市城市管理行政执法部门实施，
明示承办与办理环节
-/
def check_31bcd5be220a_18 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "市城市管理行政执法部门", .operation, "实施"⟩
theorem rule_31bcd5be220a_18 (e : Evidence) :
    review check_31bcd5be220a_18 e = .matched ↔ confirmed check_31bcd5be220a_18 e :=
  matched_iff check_31bcd5be220a_18 e
example : tests check_31bcd5be220a_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十五条（节选）　工程竣工验收由建设单位组织实施。
明示承办与办理环节
-/
def check_8dc7d9afe504_15 : Rule :=
  ⟨"工程竣工验收", false, .unit, "建设单位", .operation, "组织实施"⟩
theorem rule_8dc7d9afe504_15 (e : Evidence) :
    review check_8dc7d9afe504_15 e = .matched ↔ confirmed check_8dc7d9afe504_15 e :=
  matched_iff check_8dc7d9afe504_15 e
example : tests check_8dc7d9afe504_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第二十四条（节选）　本条例规定的市住房和城乡建设行政主管部门管理范围内的行政处罚由市城市管理行政执法部门实施，
明示承办与办理环节
-/
def check_8dc7d9afe504_24 : Rule :=
  ⟨"本条例规定的市住房和城乡建设行政主管部门管理范围内的行政处罚", false, .department, "市城市管理行政执法部门", .operation, "实施"⟩
theorem rule_8dc7d9afe504_24 (e : Evidence) :
    review check_8dc7d9afe504_24 e = .matched ↔ confirmed check_8dc7d9afe504_24 e :=
  matched_iff check_8dc7d9afe504_24 e
example : tests check_8dc7d9afe504_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第八条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，经土地使用权人同意，可以由县（区）人民政府负责组织协调，
可选承办与办理环节
-/
def check_0fe9c2265cb7_8 : Rule :=
  ⟨"待建土地、空闲厂区、边角空地等场所闲置的，经土地使用权人同意，可以", true, .government, "县（区）人民政府", .response, "负责组织协调"⟩
theorem rule_0fe9c2265cb7_8 (e : Evidence) :
    review check_0fe9c2265cb7_8 e = .matched ↔ confirmed check_0fe9c2265cb7_8 e :=
  matched_iff check_0fe9c2265cb7_8 e
example : tests check_0fe9c2265cb7_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第三十三条（节选）　有违反本条例规定行为，应当恢复原状的，当事人逾期未履行的，由湿地保护主管部门组织代为恢复，
明示承办与办理环节
-/
def check_5cacc39e9402_33 : Rule :=
  ⟨"有违反本条例规定行为，应当恢复原状的，当事人逾期未履行的，", false, .department, "湿地保护主管部门", .operation, "组织代为恢复"⟩
theorem rule_5cacc39e9402_33 (e : Evidence) :
    review check_5cacc39e9402_33 e = .matched ↔ confirmed check_5cacc39e9402_33 e :=
  matched_iff check_5cacc39e9402_33 e
example : tests check_5cacc39e9402_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第三十七条（节选）　违反本条例第十七条第一款规定，建设单位将未取得《商品住房交付使用条件确认书》的商品住房交付使用的，由城市管理行政执法部门责令限期补办手续，
明示承办与办理环节
-/
def check_7ec2117abf3f_37 : Rule :=
  ⟨"违反本条例第十七条第一款规定，建设单位将未取得《商品住房交付使用条件确认书》的商品住房交付使用的，", false, .department, "城市管理行政执法部门", .order, "责令限期补办手续"⟩
theorem rule_7ec2117abf3f_37 (e : Evidence) :
    review check_7ec2117abf3f_37 e = .matched ↔ confirmed check_7ec2117abf3f_37 e :=
  matched_iff check_7ec2117abf3f_37 e
example : tests check_7ec2117abf3f_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第三十二条（节选）　本条例规定的市住房和城乡建设行政主管部门管理范围内的行政处罚由市城市管理行政执法部门实施，
明示承办与办理环节
-/
def check_89320eefb500_32 : Rule :=
  ⟨"本条例规定的市住房和城乡建设行政主管部门管理范围内的行政处罚", false, .department, "市城市管理行政执法部门", .operation, "实施"⟩
theorem rule_89320eefb500_32 (e : Evidence) :
    review check_89320eefb500_32 e = .matched ↔ confirmed check_89320eefb500_32 e :=
  matched_iff check_89320eefb500_32 e
example : tests check_89320eefb500_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
