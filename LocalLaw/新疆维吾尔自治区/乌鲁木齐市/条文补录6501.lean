import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十四条（节选）　本市地方性法规需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_4fb05441b184_44 : Rule :=
  ⟨"本市地方性法规需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_4fb05441b184_44 (e : Evidence) :
    review check_4fb05441b184_44 e = .matched ↔ confirmed check_4fb05441b184_44 e :=
  matched_iff check_4fb05441b184_44 e
example : tests check_4fb05441b184_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十六条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，由城乡规划主管部门责令停止建设，
明示承办与办理环节
-/
def check_4c38efe96492_46 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，", false, .department, "城乡规划主管部门", .order, "责令停止建设"⟩
theorem rule_4c38efe96492_46 (e : Evidence) :
    review check_4c38efe96492_46 e = .matched ↔ confirmed check_4c38efe96492_46 e :=
  matched_iff check_4c38efe96492_46 e
example : tests check_4c38efe96492_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十条（节选）　城市热力工程的设计、施工、监理应当符合有关技术标准和规范，由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_b5316fb27c78_10 : Rule :=
  ⟨"城市热力工程的设计、施工、监理应当符合有关技术标准和规范，", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_b5316fb27c78_10 (e : Evidence) :
    review check_b5316fb27c78_10 e = .matched ↔ confirmed check_b5316fb27c78_10 e :=
  matched_iff check_b5316fb27c78_10 e
example : tests check_b5316fb27c78_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十四条（节选）　违反本条例规定，擅自设置户外商业、公益广告设施的，由城市管理行政主管部门责令限期拆除，
明示承办与办理环节
-/
def check_b8a3b682fcd5_24 : Rule :=
  ⟨"违反本条例规定，擅自设置户外商业、公益广告设施的，", false, .department, "城市管理行政主管部门", .order, "责令限期拆除"⟩
theorem rule_b8a3b682fcd5_24 (e : Evidence) :
    review check_b8a3b682fcd5_24 e = .matched ↔ confirmed check_b8a3b682fcd5_24 e :=
  matched_iff check_b8a3b682fcd5_24 e
example : tests check_b8a3b682fcd5_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十四条（节选）　市、区（县）人民政府应当确定联合审验的主办部门，由主办部门组织联合审验工作。
明示承办与办理环节
-/
def check_55bb1cc815a9_24 : Rule :=
  ⟨"市、区（县）人民政府应当确定联合审验的主办部门，", false, .department, "主办部门", .operation, "组织联合审验工作"⟩
theorem rule_55bb1cc815a9_24 (e : Evidence) :
    review check_55bb1cc815a9_24 e = .matched ↔ confirmed check_55bb1cc815a9_24 e :=
  matched_iff check_55bb1cc815a9_24 e
example : tests check_55bb1cc815a9_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十四条（节选）　非居民生活用水超计划或者超定额用水实行累进加价收费制度，累进加价水费由市计划节约用水管理机构负责收取，
明示承办与办理环节
-/
def check_6ecc7719b904_14 : Rule :=
  ⟨"非居民生活用水超计划或者超定额用水实行累进加价收费制度，累进加价水费", false, .agency, "市计划节约用水管理机构", .operation, "负责收取"⟩
theorem rule_6ecc7719b904_14 (e : Evidence) :
    review check_6ecc7719b904_14 e = .matched ↔ confirmed check_6ecc7719b904_14 e :=
  matched_iff check_6ecc7719b904_14 e
example : tests check_6ecc7719b904_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十八条（节选）　雷电易发区内的矿区、旅游景点或者投入使用的建（构）筑物、设施需要单独安装防雷装置的，防雷装置的设计审核和竣工验收由气象主管机构负责。
明示承办与办理环节
-/
def check_4dbf274a3075_18 : Rule :=
  ⟨"雷电易发区内的矿区、旅游景点或者投入使用的建（构）筑物、设施需要单独安装防雷装置的，防雷装置的设计审核和竣工验收", false, .agency, "气象主管机构", .operation, "负责"⟩
theorem rule_4dbf274a3075_18 (e : Evidence) :
    review check_4dbf274a3075_18 e = .matched ↔ confirmed check_4dbf274a3075_18 e :=
  matched_iff check_4dbf274a3075_18 e
example : tests check_4dbf274a3075_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
