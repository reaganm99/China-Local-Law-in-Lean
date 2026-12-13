import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十一条（节选）　市级历史文化名城，历史文化名镇、名村、街区，传统风貌区历史文化价值受到严重损害的，由市城乡规划主管部门会同市文物主管部门提请市人民政府责令所在地区县（自治县）人民政府限期采取补救措施，
会同机构与办理环节
-/
def check_ddf2fb5a196c_41 : Rule :=
  ⟨"市级历史文化名城，历史文化名镇、名村、街区，传统风貌区历史文化价值受到严重损害的，由市城乡规划主管部门", "市文物主管部门", "提请市人民政府责令所在地区县（自治县）人民政府限期采取补救措施", false⟩
theorem rule_ddf2fb5a196c_41 (e : Evidence) :
    review check_ddf2fb5a196c_41 e = .matched ↔ confirmed check_ddf2fb5a196c_41 e :=
  matched_iff check_ddf2fb5a196c_41 e
example : tests check_ddf2fb5a196c_41 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第七条（节选）　具体管理办法由市财政部门会同市民政部门制定。
会同机构与办理环节
-/
def check_5d91112b9b8a_7 : Rule :=
  ⟨"具体管理办法由市财政部门", "市民政部门", "制定", false⟩
theorem rule_5d91112b9b8a_7 (e : Evidence) :
    review check_5d91112b9b8a_7 e = .matched ↔ confirmed check_5d91112b9b8a_7 e :=
  matched_iff check_5d91112b9b8a_7 e
example : tests check_5d91112b9b8a_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第五十条（节选）　基层法律服务所开展法律服务的收费办法和收费标准，由市价格主管部门会同市司法行政部门制定。
会同机构与办理环节
-/
def check_6ddbca4bca15_50 : Rule :=
  ⟨"基层法律服务所开展法律服务的收费办法和收费标准，由市价格主管部门", "市司法行政部门", "制定", false⟩
theorem rule_6ddbca4bca15_50 (e : Evidence) :
    review check_6ddbca4bca15_50 e = .matched ↔ confirmed check_6ddbca4bca15_50 e :=
  matched_iff check_6ddbca4bca15_50 e
example : tests check_6ddbca4bca15_50 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十一条（节选）　工会会同所在单位开展思想、文化、技术教育，
会同机构与办理环节
-/
def check_bbaa37f8d789_31 : Rule :=
  ⟨"工会", "所在单位", "开展思想、文化、技术教育", false⟩
theorem rule_bbaa37f8d789_31 (e : Evidence) :
    review check_bbaa37f8d789_31 e = .matched ↔ confirmed check_bbaa37f8d789_31 e :=
  matched_iff check_bbaa37f8d789_31 e
example : tests check_bbaa37f8d789_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十九条（节选）　市住房城乡建设主管部门应当会同有关主管部门加强对既有公共建筑的运行节能管理，
会同机构与办理环节
-/
def check_16d9b2888cc0_29 : Rule :=
  ⟨"市住房城乡建设主管部门应当", "有关主管部门", "加强对既有公共建筑的运行节能管理", false⟩
theorem rule_16d9b2888cc0_29 (e : Evidence) :
    review check_16d9b2888cc0_29 e = .matched ↔ confirmed check_16d9b2888cc0_29 e :=
  matched_iff check_16d9b2888cc0_29 e
example : tests check_16d9b2888cc0_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十二条（节选）　具体规定由市税务主管部门会同市技术市场主管部门制定。
会同机构与办理环节
-/
def check_a3e27370ee86_22 : Rule :=
  ⟨"具体规定由市税务主管部门", "市技术市场主管部门", "制定", false⟩
theorem rule_a3e27370ee86_22 (e : Evidence) :
    review check_a3e27370ee86_22 e = .matched ↔ confirmed check_a3e27370ee86_22 e :=
  matched_iff check_a3e27370ee86_22 e
example : tests check_a3e27370ee86_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十三条（节选）　中心城区的畜禽禁养区由市生态环境主管部门会同市农业农村部门提出方案，
会同机构与办理环节
-/
def check_a2ce1adef102_43 : Rule :=
  ⟨"中心城区的畜禽禁养区由市生态环境主管部门", "市农业农村部门", "提出方案", false⟩
theorem rule_a2ce1adef102_43 (e : Evidence) :
    review check_a2ce1adef102_43 e = .matched ↔ confirmed check_a2ce1adef102_43 e :=
  matched_iff check_a2ce1adef102_43 e
example : tests check_a2ce1adef102_43 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第九条（节选）　河道的具体管理范围，由区县（自治县）水行政主管部门会同规划自然资源等部门划定，
会同机构与办理环节
-/
def check_d67616795869_9 : Rule :=
  ⟨"河道的具体管理范围，由区县（自治县）水行政主管部门", "规划自然资源等部门", "划定", false⟩
theorem rule_d67616795869_9 (e : Evidence) :
    review check_d67616795869_9 e = .matched ↔ confirmed check_d67616795869_9 e :=
  matched_iff check_d67616795869_9 e
example : tests check_d67616795869_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十条（节选）　蚕种的供应价格由市蚕种行政主管部门会同市物价部门制定。
会同机构与办理环节
-/
def check_bc4b0a915e8e_30 : Rule :=
  ⟨"蚕种的供应价格由市蚕种行政主管部门", "市物价部门", "制定", false⟩
theorem rule_bc4b0a915e8e_30 (e : Evidence) :
    review check_bc4b0a915e8e_30 e = .matched ↔ confirmed check_bc4b0a915e8e_30 e :=
  matched_iff check_bc4b0a915e8e_30 e
example : tests check_bc4b0a915e8e_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第三十九条（节选）　市财政部门会同市交通运输主管部门建立与运营安全和服务质量挂钩的财政补贴机制。
会同机构与办理环节
-/
def check_ffbbccced29c_39 : Rule :=
  ⟨"市财政部门", "市交通运输主管部门", "建立与运营安全和服务质量挂钩的财政补贴机制", false⟩
theorem rule_ffbbccced29c_39 (e : Evidence) :
    review check_ffbbccced29c_39 e = .matched ↔ confirmed check_ffbbccced29c_39 e :=
  matched_iff check_ffbbccced29c_39 e
example : tests check_ffbbccced29c_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十六条（节选）　市商务部门会同农业农村、市场监管等部门推动火锅产业要素数字化平台建设，
会同机构与办理环节
-/
def check_e17ec1af8ed5_16 : Rule :=
  ⟨"市商务部门", "农业农村、市场监管等部门", "推动火锅产业要素数字化平台建设", false⟩
theorem rule_e17ec1af8ed5_16 (e : Evidence) :
    review check_e17ec1af8ed5_16 e = .matched ↔ confirmed check_e17ec1af8ed5_16 e :=
  matched_iff check_e17ec1af8ed5_16 e
example : tests check_e17ec1af8ed5_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
