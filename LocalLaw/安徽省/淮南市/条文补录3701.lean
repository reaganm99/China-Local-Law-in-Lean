import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第八条（节选）　工程建设确需占用或者拆迁中小学校的，建设单位应当按照先建后拆的原则，根据中小学校建设规划，就近补建或者重建。
条件履责分支核对
-/
def check_e1c557807f48_8 : Rule := ⟨"工程建设确需占用或者拆迁中小学校的", .caseFact, "建设单位", .duty, "按照先建后拆的原则，根据中小学校建设规划，就近补建或者重建"⟩
theorem rule_e1c557807f48_8 (e : Evidence) :
    favorable (review check_e1c557807f48_8 e) ↔ supported check_e1c557807f48_8 e :=
  review_iff check_e1c557807f48_8 e
example : tests check_e1c557807f48_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十条（节选）　教职员工在履行职责中因故意或者重大过失造成学生人身伤害事故的，学校赔偿后，可以依法向该教职员工追偿。
事后授权分支核对
-/
def check_328fb01f80c8_30 : Rule := ⟨"教职员工在履行职责中因故意或者重大过失造成学生人身伤害事故的，学校赔偿后", .after, "", .permission, "依法向该教职员工追偿"⟩
theorem rule_328fb01f80c8_30 (e : Evidence) :
    favorable (review check_328fb01f80c8_30 e) ↔ supported check_328fb01f80c8_30 e :=
  review_iff check_328fb01f80c8_30 e
example : tests check_328fb01f80c8_30 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第九条（节选）　公共资源交易目录制定、修订，涉及重大公共利益的，应当公开征求意见。
条件履责分支核对
-/
def check_ce3e65f7da7d_9 : Rule := ⟨"公共资源交易目录制定、修订，涉及重大公共利益的", .caseFact, "", .duty, "公开征求意见"⟩
theorem rule_ce3e65f7da7d_9 (e : Evidence) :
    favorable (review check_ce3e65f7da7d_9 e) ↔ supported check_ce3e65f7da7d_9 e :=
  review_iff check_ce3e65f7da7d_9 e
example : tests check_ce3e65f7da7d_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十九条（节选）　已饲养的非禁养犬只超出限养数量的，养犬人在本条例施行后三十日内申请办理养犬登记的，可以继续饲养。
条件授权分支核对
-/
def check_78121957ff9c_39 : Rule := ⟨"已饲养的非禁养犬只超出限养数量的，养犬人在本条例施行后三十日内申请办理养犬登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_78121957ff9c_39 (e : Evidence) :
    favorable (review check_78121957ff9c_39 e) ↔ supported check_78121957ff9c_39 e :=
  review_iff check_78121957ff9c_39 e
example : tests check_78121957ff9c_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第七条（节选）　在城市公共供水管网覆盖区域内，供水能力能够满足需要的，不得新建设施取用地下水。
条件禁令分支核对
-/
def check_62594e7cd1ca_7 : Rule := ⟨"在城市公共供水管网覆盖区域内，供水能力能够满足需要的", .caseFact, "", .ban, "新建设施取用地下水"⟩
theorem rule_62594e7cd1ca_7 (e : Evidence) :
    favorable (review check_62594e7cd1ca_7 e) ↔ supported check_62594e7cd1ca_7 e :=
  review_iff check_62594e7cd1ca_7 e
example : tests check_62594e7cd1ca_7 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十三条（节选）　工程施工中发现城市公共供水管网的，应当停止施工，及时告知供水企业。
条件履责分支核对
-/
def check_62594e7cd1ca_23 : Rule := ⟨"工程施工中发现城市公共供水管网的", .caseFact, "", .duty, "停止施工，及时告知供水企业"⟩
theorem rule_62594e7cd1ca_23 (e : Evidence) :
    favorable (review check_62594e7cd1ca_23 e) ↔ supported check_62594e7cd1ca_23 e :=
  review_iff check_62594e7cd1ca_23 e
example : tests check_62594e7cd1ca_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十四条（节选）　依照本条例规定，被强制收回、回购保障性住房，逾期拒不执行的，市房地产行政主管部门可以依法申请人民法院强制执行。
条件授权分支核对
-/
def check_9e2aeb89dcff_34 : Rule := ⟨"依照本条例规定，被强制收回、回购保障性住房，逾期拒不执行的", .caseFact, "市房地产行政主管部门", .permission, "依法申请人民法院强制执行"⟩
theorem rule_9e2aeb89dcff_34 (e : Evidence) :
    favorable (review check_9e2aeb89dcff_34 e) ↔ supported check_9e2aeb89dcff_34 e :=
  review_iff check_9e2aeb89dcff_34 e
example : tests check_9e2aeb89dcff_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第十五条（节选）　建设系统各专业管理部门形成的具有长期和永久保存价值的业务管理和业务技术档案，在本单位保管使用一至五年后，应当按照规定向市城市建设档案管理机构移交。
事后履责分支核对
-/
def check_55060b2510ec_15 : Rule := ⟨"建设系统各专业管理部门形成的具有长期和永久保存价值的业务管理和业务技术档案，在本单位保管使用一至五年后", .after, "", .duty, "按照规定向市城市建设档案管理机构移交"⟩
theorem rule_55060b2510ec_15 (e : Evidence) :
    favorable (review check_55060b2510ec_15 e) ↔ supported check_55060b2510ec_15 e :=
  review_iff check_55060b2510ec_15 e
example : tests check_55060b2510ec_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二十四条（节选）　建设单位在办理建设工程规划许可证前，应当到市城市建设档案管理机构查询施工地段的地下管网（线）工程档案，取得该施工地段地下管网（线）现状资料。
事前履责分支核对
-/
def check_55060b2510ec_24 : Rule := ⟨"建设单位在办理建设工程规划许可证前", .before, "", .duty, "到市城市建设档案管理机构查询施工地段的地下管网（线）工程档案，取得该施工地段地下管网（线）现状资料"⟩
theorem rule_55060b2510ec_24 (e : Evidence) :
    favorable (review check_55060b2510ec_24 e) ↔ supported check_55060b2510ec_24 e :=
  review_iff check_55060b2510ec_24 e
example : tests check_55060b2510ec_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十六条（节选）　新建、改建、扩建地上地下管线时，应当与树木以及绿化设施保持规定的安全距离或者采取必要的保护措施，兼顾管线安全和树木生长需要。
当时履责分支核对
-/
def check_108a9d5d5014_16 : Rule := ⟨"新建、改建、扩建地上地下管线时", .atEvent, "", .duty, "与树木以及绿化设施保持规定的安全距离或者采取必要的保护措施，兼顾管线安全和树木生长需要"⟩
theorem rule_108a9d5d5014_16 (e : Evidence) :
    favorable (review check_108a9d5d5014_16 e) ↔ supported check_108a9d5d5014_16 e :=
  review_iff check_108a9d5d5014_16 e
example : tests check_108a9d5d5014_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十条（节选）　新建建筑需要用热的，应当安装经法定计量检定机构检定合格的热量计量和调控装置，实现分户控制、以表计量。
条件履责分支核对
-/
def check_3915041743a0_20 : Rule := ⟨"新建建筑需要用热的", .caseFact, "", .duty, "安装经法定计量检定机构检定合格的热量计量和调控装置，实现分户控制、以表计量"⟩
theorem rule_3915041743a0_20 (e : Evidence) :
    favorable (review check_3915041743a0_20 e) ↔ supported check_3915041743a0_20 e :=
  review_iff check_3915041743a0_20 e
example : tests check_3915041743a0_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二十三条（节选）　发生电梯事故、存在事故隐患未及时消除，或者存在其他电梯安全管理问题的，市场监督管理部门应当约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件履责分支核对
-/
def check_36bb9d6bc32e_23 : Rule := ⟨"发生电梯事故、存在事故隐患未及时消除，或者存在其他电梯安全管理问题的", .caseFact, "市场监督管理部门", .duty, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_36bb9d6bc32e_23 (e : Evidence) :
    favorable (review check_36bb9d6bc32e_23 e) ↔ supported check_36bb9d6bc32e_23 e :=
  review_iff check_36bb9d6bc32e_23 e
example : tests check_36bb9d6bc32e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
