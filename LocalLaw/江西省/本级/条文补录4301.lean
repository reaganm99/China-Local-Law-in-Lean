import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十七条（节选）　任何单位和个人不得有下列侵犯他人专利权的行为：（一）未经许可制造专利产品或者未经许可使用专利方法的；（二）未经许可销售、许诺销售专利产品或者未经许可使用专利方法直接获得产品的；（三）未经许可进口专利产品或者未经许可使用专利方法直接获得产品的；（四）其他侵犯他人专利权的行为。
逐项禁令核对
-/
def check_a0df11f840b3_27 : Rule := ⟨.prohibition, "任何单位和个人不得有下列侵犯他人专利权的行为：", ["未经许可制造专利产品或者未经许可使用专利方法的", "未经许可销售、许诺销售专利产品或者未经许可使用专利方法直接获得产品的", "未经许可进口专利产品或者未经许可使用专利方法直接获得产品的", "其他侵犯他人专利权的行为"]⟩
theorem rule_a0df11f840b3_27 (e : Evidence) (k : Nat) (s : String) (h : check_a0df11f840b3_27.items[k]? = some s) :
    (review check_a0df11f840b3_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a0df11f840b3_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a0df11f840b3_27 e k s h, applicable check_a0df11f840b3_27 e k s h⟩
example : probes check_a0df11f840b3_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十五条（节选）　企业工会会员代表大会应当履行下列职权：（一）审议和批准企业工会委员会的工作报告；（二）审议和批准企业工会委员会经费收支预算决算情况报告、经费审查委员会工作报告；（三）评议企业工会开展工作、建设职工之家情况以及企业工会主席、副主席履行职责情况；（四）选举和补选企业工会委员会和经费审查委员会组成人员；（五）选举和补选出席上一级工会代表大会的代表；（六）罢免其所选举的代表、企业工会委员会组成人员；（七）讨论决定企业工会其他重大事项。
逐项履行核对
-/
def check_12f2dd1ceadb_15 : Rule := ⟨.duty, "企业工会会员代表大会应当履行下列职权：", ["审议和批准企业工会委员会的工作报告", "审议和批准企业工会委员会经费收支预算决算情况报告、经费审查委员会工作报告", "评议企业工会开展工作、建设职工之家情况以及企业工会主席、副主席履行职责情况", "选举和补选企业工会委员会和经费审查委员会组成人员", "选举和补选出席上一级工会代表大会的代表", "罢免其所选举的代表、企业工会委员会组成人员", "讨论决定企业工会其他重大事项"]⟩
theorem rule_12f2dd1ceadb_15 (e : Evidence) (k : Nat) (s : String) (h : check_12f2dd1ceadb_15.items[k]? = some s) :
    (review check_12f2dd1ceadb_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_12f2dd1ceadb_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_12f2dd1ceadb_15 e k s h, applicable check_12f2dd1ceadb_15 e k s h⟩
example : probes check_12f2dd1ceadb_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十二条（节选）　工资集体协商代表应当履行下列职责:（一）参加工资集体协商，提出协商意见；（二）及时向本方人员公布工资集体协商情况并征求意见，接受本方人员询问；（三）收集、提供与工资集体协商有关的情况和资料；（四）代表本方参加工资集体协商争议的处理；（五）监督工资集体合同的履行；（六）法律、法规规定的其他职责。
逐项履行核对
-/
def check_835ef11d152a_12 : Rule := ⟨.duty, "工资集体协商代表应当履行下列职责:", ["参加工资集体协商，提出协商意见", "及时向本方人员公布工资集体协商情况并征求意见，接受本方人员询问", "收集、提供与工资集体协商有关的情况和资料", "代表本方参加工资集体协商争议的处理", "监督工资集体合同的履行", "法律、法规规定的其他职责"]⟩
theorem rule_835ef11d152a_12 (e : Evidence) (k : Nat) (s : String) (h : check_835ef11d152a_12.items[k]? = some s) :
    (review check_835ef11d152a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_835ef11d152a_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_835ef11d152a_12 e k s h, applicable check_835ef11d152a_12 e k s h⟩
example : probes check_835ef11d152a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十条（节选）　公路建设资金可以采取下列方式筹集：（一）财政拨款，包括依法征税筹集的公路建设专项资金转为的财政拨款；（二）国内外金融机构或者外国政府贷款、赠款；（三）国内外企业或者其他组织、个人的投资、捐款；（四）依法出让公路收费权的收入；（五）开发、经营公路的公司依法发行股票、公司债券；（六）法律或者国务院规定的其他方式。
逐项权限核对
-/
def check_831da815302e_10 : Rule := ⟨.option, "公路建设资金可以采取下列方式筹集：", ["财政拨款，包括依法征税筹集的公路建设专项资金转为的财政拨款", "国内外金融机构或者外国政府贷款、赠款", "国内外企业或者其他组织、个人的投资、捐款", "依法出让公路收费权的收入", "开发、经营公路的公司依法发行股票、公司债券", "法律或者国务院规定的其他方式"]⟩
theorem rule_831da815302e_10 (e : Evidence) (k : Nat) (s : String) (h : check_831da815302e_10.items[k]? = some s) :
    (review check_831da815302e_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_831da815302e_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_831da815302e_10 e k s h, applicable check_831da815302e_10 e k s h⟩
example : probes check_831da815302e_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十九条（节选）　车辆通行高速公路，不得有下列拒交、逃交、少交车辆通行费的行为：（一）调换或者使用伪造的通行卡或者凭证；（二）冒充享受车辆通行费减免政策车辆；（三）采取冲磅、跳磅、刹磅等非法方式妨碍正常计重；（四）故意损坏、屏蔽通行卡或者干扰联网收费系统正常运行；（五）其他拒交、逃交、少交车辆通行费的行为。
逐项禁令核对
-/
def check_831da815302e_49 : Rule := ⟨.prohibition, "车辆通行高速公路，不得有下列拒交、逃交、少交车辆通行费的行为：", ["调换或者使用伪造的通行卡或者凭证", "冒充享受车辆通行费减免政策车辆", "采取冲磅、跳磅、刹磅等非法方式妨碍正常计重", "故意损坏、屏蔽通行卡或者干扰联网收费系统正常运行", "其他拒交、逃交、少交车辆通行费的行为"]⟩
theorem rule_831da815302e_49 (e : Evidence) (k : Nat) (s : String) (h : check_831da815302e_49.items[k]? = some s) :
    (review check_831da815302e_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_831da815302e_49 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_831da815302e_49 e k s h, applicable check_831da815302e_49 e k s h⟩
example : probes check_831da815302e_49 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十八条（节选）　县级以上人民政府农业农村主管部门和其他有关部门及有关组织应当对农民专业合作社的建设和发展提供下列指导和服务：（一）开展农民专业合作社相关法律、法规的宣传教育；（二）指导拟定农民专业合作社章程，引导农民专业合作社完善运行机制；（三）组织县乡镇基层农民专业合作社辅导员和农民专业合作社经营管理人员进行专业知识和技术培训；（四）开展农民专业合作社示范工作，培育、推广农民专业合作社示范典型；（五）引导农民专业合作社开展标准化生产和规模经营，建立健全农产品质量安全管理制度；（六）引导农民专业合作社申请使用无公害农产品、绿色食品、有机食品、农产品地理标志，注册农产品商标，创建具有地方特色的农产品品牌；（七）加强农民专业合作社信息服务网络和市场营销平台建设，帮助农民专业合作社与农产品销售、加工企业对接，扶持农民专业合作社通过农业会展等形式营销农产品；（八）依法对农民专业合作社会计工作进行指导和监督。
逐项履行核对
-/
def check_b3e0c991adfe_28 : Rule := ⟨.duty, "县级以上人民政府农业农村主管部门和其他有关部门及有关组织应当对农民专业合作社的建设和发展提供下列指导和服务：", ["开展农民专业合作社相关法律、法规的宣传教育", "指导拟定农民专业合作社章程，引导农民专业合作社完善运行机制", "组织县乡镇基层农民专业合作社辅导员和农民专业合作社经营管理人员进行专业知识和技术培训", "开展农民专业合作社示范工作，培育、推广农民专业合作社示范典型", "引导农民专业合作社开展标准化生产和规模经营，建立健全农产品质量安全管理制度", "引导农民专业合作社申请使用无公害农产品、绿色食品、有机食品、农产品地理标志，注册农产品商标，创建具有地方特色的农产品品牌", "加强农民专业合作社信息服务网络和市场营销平台建设，帮助农民专业合作社与农产品销售、加工企业对接，扶持农民专业合作社通过农业会展等形式营销农产品", "依法对农民专业合作社会计工作进行指导和监督"]⟩
theorem rule_b3e0c991adfe_28 (e : Evidence) (k : Nat) (s : String) (h : check_b3e0c991adfe_28.items[k]? = some s) :
    (review check_b3e0c991adfe_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b3e0c991adfe_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b3e0c991adfe_28 e k s h, applicable check_b3e0c991adfe_28 e k s h⟩
example : probes check_b3e0c991adfe_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第八条（节选）　人力资源和社会保障主管部门履行下列监察职责：（一）宣传劳动保障法律、法规、规章，督促用人单位、职业介绍机构和劳动者贯彻执行；（二）监督检查用人单位和职业介绍机构遵守劳动保障法律、法规、规章的情况；（三）受理对违反劳动保障法律、法规、规章行为的检举和控告；（四）依法处理违反劳动保障法律、法规、规章的行为；（五）法律、法规、规章规定的其他监察职责。
逐项分工核对
-/
def check_03cd4416a7de_8 : Rule := ⟨.responsibility, "人力资源和社会保障主管部门履行下列监察职责：", ["宣传劳动保障法律、法规、规章，督促用人单位、职业介绍机构和劳动者贯彻执行", "监督检查用人单位和职业介绍机构遵守劳动保障法律、法规、规章的情况", "受理对违反劳动保障法律、法规、规章行为的检举和控告", "依法处理违反劳动保障法律、法规、规章的行为", "法律、法规、规章规定的其他监察职责"]⟩
theorem rule_03cd4416a7de_8 (e : Evidence) (k : Nat) (s : String) (h : check_03cd4416a7de_8.items[k]? = some s) :
    (review check_03cd4416a7de_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_03cd4416a7de_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_03cd4416a7de_8 e k s h, applicable check_03cd4416a7de_8 e k s h⟩
example : probes check_03cd4416a7de_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十条（节选）　劳动保障监察人员依法实施劳动保障监察时，行使下列职权：（一）进入用人单位或者职业介绍机构了解其执行劳动保障法律、法规、规章的情况，询问有关人员，并可以记录、录音；（二）查阅、复印有关资料；（三）对用人单位的劳动场所或者职业介绍机构的服务场所进行检查，必要时，可以对有关场景进行录像、拍照；（四）要求被检查单位在规定的期限内，就劳动保障监察人员询问的有关问题据实作出书面答复；（五）制止、纠正违反劳动保障法律、法规、规章的行为；（六）法律、法规、规章赋予的其他职权。
逐项职权核对
-/
def check_03cd4416a7de_10 : Rule := ⟨.power, "劳动保障监察人员依法实施劳动保障监察时，行使下列职权：", ["进入用人单位或者职业介绍机构了解其执行劳动保障法律、法规、规章的情况，询问有关人员，并可以记录、录音", "查阅、复印有关资料", "对用人单位的劳动场所或者职业介绍机构的服务场所进行检查，必要时，可以对有关场景进行录像、拍照", "要求被检查单位在规定的期限内，就劳动保障监察人员询问的有关问题据实作出书面答复", "制止、纠正违反劳动保障法律、法规、规章的行为", "法律、法规、规章赋予的其他职权"]⟩
theorem rule_03cd4416a7de_10 (e : Evidence) (k : Nat) (s : String) (h : check_03cd4416a7de_10.items[k]? = some s) :
    (review check_03cd4416a7de_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_03cd4416a7de_10 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_03cd4416a7de_10 e k s h, applicable check_03cd4416a7de_10 e k s h⟩
example : probes check_03cd4416a7de_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第二十条（节选）　提出迁移古树名木申请时，必须同时提交下列文件：（一）申请书；（二）建设项目批准文件；（三）迁移方案，其中古树名木属集体或者个人所有的，方案中还必须附有迁移补偿协议。
逐项履行核对
-/
def check_eebe8a9883e1_20 : Rule := ⟨.duty, "提出迁移古树名木申请时，必须同时提交下列文件：", ["申请书", "建设项目批准文件", "迁移方案，其中古树名木属集体或者个人所有的，方案中还必须附有迁移补偿协议"]⟩
theorem rule_eebe8a9883e1_20 (e : Evidence) (k : Nat) (s : String) (h : check_eebe8a9883e1_20.items[k]? = some s) :
    (review check_eebe8a9883e1_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_eebe8a9883e1_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_eebe8a9883e1_20 e k s h, applicable check_eebe8a9883e1_20 e k s h⟩
example : probes check_eebe8a9883e1_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十二条（节选）　市、县人民政府土地主管部门应当会同有关部门向预期土地使用者提供下列资料：（一）本条例第八条第一款第一至四项所列资料；（二）土地使用者应当具有的资格要求；（三）建筑物的出售和管理的有关规定；（四）需要提供的其他资料。
逐项履行核对
-/
def check_0a05f7f7fd9a_12 : Rule := ⟨.duty, "市、县人民政府土地主管部门应当会同有关部门向预期土地使用者提供下列资料：", ["本条例第八条第一款第一至四项所列资料", "土地使用者应当具有的资格要求", "建筑物的出售和管理的有关规定", "需要提供的其他资料"]⟩
theorem rule_0a05f7f7fd9a_12 (e : Evidence) (k : Nat) (s : String) (h : check_0a05f7f7fd9a_12.items[k]? = some s) :
    (review check_0a05f7f7fd9a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0a05f7f7fd9a_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0a05f7f7fd9a_12 e k s h, applicable check_0a05f7f7fd9a_12 e k s h⟩
example : probes check_0a05f7f7fd9a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十九条（节选）　县级以上人民政府民政部门和其他有关部门应当及时向社会公开下列慈善信息：（一）慈善组织登记事项；（二）慈善信托备案事项；（三）具有公开募捐资格的慈善组织名单；（四）具有出具公益性捐赠税前扣除票据资格的慈善组织名单；（五）对慈善活动的税收优惠、资助补贴等促进措施；（六）向慈善组织购买服务的信息；（七）对慈善组织、慈善信托开展检查、评估的结果；（八）对慈善组织和其他组织以及个人的表彰、处罚结果；（九）法律法规规定应当公开的其他信息。
逐项履行核对
-/
def check_b7594f51f245_39 : Rule := ⟨.duty, "县级以上人民政府民政部门和其他有关部门应当及时向社会公开下列慈善信息：", ["慈善组织登记事项", "慈善信托备案事项", "具有公开募捐资格的慈善组织名单", "具有出具公益性捐赠税前扣除票据资格的慈善组织名单", "对慈善活动的税收优惠、资助补贴等促进措施", "向慈善组织购买服务的信息", "对慈善组织、慈善信托开展检查、评估的结果", "对慈善组织和其他组织以及个人的表彰、处罚结果", "法律法规规定应当公开的其他信息"]⟩
theorem rule_b7594f51f245_39 (e : Evidence) (k : Nat) (s : String) (h : check_b7594f51f245_39.items[k]? = some s) :
    (review check_b7594f51f245_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b7594f51f245_39 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b7594f51f245_39 e k s h, applicable check_b7594f51f245_39 e k s h⟩
example : probes check_b7594f51f245_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第八条（节选）　省级河长、湖长履行下列主要职责：（一）组织领导责任水域的管理保护工作；（二）协调和督促下级人民政府和相关部门解决责任水域管理、保护和治理的重大问题；（三）组织开展巡河巡湖工作；（四）推动建立区域间协调联动机制，协调上下游、左右岸实行联防联控。
逐项分工核对
-/
def check_87b30ca91a15_8 : Rule := ⟨.responsibility, "省级河长、湖长履行下列主要职责：", ["组织领导责任水域的管理保护工作", "协调和督促下级人民政府和相关部门解决责任水域管理、保护和治理的重大问题", "组织开展巡河巡湖工作", "推动建立区域间协调联动机制，协调上下游、左右岸实行联防联控"]⟩
theorem rule_87b30ca91a15_8 (e : Evidence) (k : Nat) (s : String) (h : check_87b30ca91a15_8.items[k]? = some s) :
    (review check_87b30ca91a15_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87b30ca91a15_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_87b30ca91a15_8 e k s h, applicable check_87b30ca91a15_8 e k s h⟩
example : probes check_87b30ca91a15_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第九条（节选）　市、县级河长、湖长履行下列主要职责：（一）协调解决责任水域管理、保护和治理的重大问题；（二）部署开展责任水域的专项治理工作；（三）组织开展巡河巡湖工作；（四）推动建立部门联动机制，督促下级人民政府和相关部门处理和解决责任水域出现的问题，依法查处相关违法行为；（五）完成上级河长、湖长交办的工作事项。
逐项分工核对
-/
def check_87b30ca91a15_9 : Rule := ⟨.responsibility, "市、县级河长、湖长履行下列主要职责：", ["协调解决责任水域管理、保护和治理的重大问题", "部署开展责任水域的专项治理工作", "组织开展巡河巡湖工作", "推动建立部门联动机制，督促下级人民政府和相关部门处理和解决责任水域出现的问题，依法查处相关违法行为", "完成上级河长、湖长交办的工作事项"]⟩
theorem rule_87b30ca91a15_9 (e : Evidence) (k : Nat) (s : String) (h : check_87b30ca91a15_9.items[k]? = some s) :
    (review check_87b30ca91a15_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87b30ca91a15_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_87b30ca91a15_9 e k s h, applicable check_87b30ca91a15_9 e k s h⟩
example : probes check_87b30ca91a15_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十条（节选）　乡级河长、湖长履行下列主要职责：（一）协调和督促责任水域管理、保护和治理具体工作任务的实施，对责任水域进行巡查，及时处理发现的问题；（二）对超出职责范围无权处理的问题，履行报告职责；（三）对村级河长、湖长工作进行监督指导；（四）完成上级河长、湖长交办的工作事项。
逐项分工核对
-/
def check_87b30ca91a15_10 : Rule := ⟨.responsibility, "乡级河长、湖长履行下列主要职责：", ["协调和督促责任水域管理、保护和治理具体工作任务的实施，对责任水域进行巡查，及时处理发现的问题", "对超出职责范围无权处理的问题，履行报告职责", "对村级河长、湖长工作进行监督指导", "完成上级河长、湖长交办的工作事项"]⟩
theorem rule_87b30ca91a15_10 (e : Evidence) (k : Nat) (s : String) (h : check_87b30ca91a15_10.items[k]? = some s) :
    (review check_87b30ca91a15_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87b30ca91a15_10 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_87b30ca91a15_10 e k s h, applicable check_87b30ca91a15_10 e k s h⟩
example : probes check_87b30ca91a15_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十一条（节选）　村级河长、湖长履行下列主要职责：（一）开展责任水域的巡查，劝阻相关违法行为，对劝阻无效的，履行报告职责；（二）督促落实责任水域日常保洁和堤岸日常维养等工作任务；（三）完成上级河长、湖长交办的工作事项。
逐项分工核对
-/
def check_87b30ca91a15_11 : Rule := ⟨.responsibility, "村级河长、湖长履行下列主要职责：", ["开展责任水域的巡查，劝阻相关违法行为，对劝阻无效的，履行报告职责", "督促落实责任水域日常保洁和堤岸日常维养等工作任务", "完成上级河长、湖长交办的工作事项"]⟩
theorem rule_87b30ca91a15_11 (e : Evidence) (k : Nat) (s : String) (h : check_87b30ca91a15_11.items[k]? = some s) :
    (review check_87b30ca91a15_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87b30ca91a15_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_87b30ca91a15_11 e k s h, applicable check_87b30ca91a15_11 e k s h⟩
example : probes check_87b30ca91a15_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十八条（节选）　审计机关应当对被审计单位有关资源开发利用和保护、污染防治、生态保护、节能减排及其他资源环境事项的财政收支、财务收支情况，依法进行审计监督，包括下列内容：（一）资源环保资金的征收、分配、使用和管理情况；（二）资源环保项目的建设和绩效情况；（三）法律、法规和规章规定的其他情况。
逐项履行核对
-/
def check_b27ad4300a79_28 : Rule := ⟨.duty, "审计机关应当对被审计单位有关资源开发利用和保护、污染防治、生态保护、节能减排及其他资源环境事项的财政收支、财务收支情况，依法进行审计监督，包括下列内容：", ["资源环保资金的征收、分配、使用和管理情况", "资源环保项目的建设和绩效情况", "法律、法规和规章规定的其他情况"]⟩
theorem rule_b27ad4300a79_28 (e : Evidence) (k : Nat) (s : String) (h : check_b27ad4300a79_28.items[k]? = some s) :
    (review check_b27ad4300a79_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b27ad4300a79_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b27ad4300a79_28 e k s h, applicable check_b27ad4300a79_28 e k s h⟩
example : probes check_b27ad4300a79_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十九条（节选）　审计机关应当按照国家有关规定和国际公认的会计、审计准则，对国际组织和外国政府援助、贷款项目的财务收支情况，依法进行审计监督，包括下列内容：（一）财务报告编制和会计资料管理情况；（二）遵守合同协定和资金来源、拨付、核算情况；（三）资金管理、使用、偿还借贷和绩效情况；（四）法律、法规和规章规定的其他情况。
逐项履行核对
-/
def check_b27ad4300a79_29 : Rule := ⟨.duty, "审计机关应当按照国家有关规定和国际公认的会计、审计准则，对国际组织和外国政府援助、贷款项目的财务收支情况，依法进行审计监督，包括下列内容：", ["财务报告编制和会计资料管理情况", "遵守合同协定和资金来源、拨付、核算情况", "资金管理、使用、偿还借贷和绩效情况", "法律、法规和规章规定的其他情况"]⟩
theorem rule_b27ad4300a79_29 (e : Evidence) (k : Nat) (s : String) (h : check_b27ad4300a79_29.items[k]? = some s) :
    (review check_b27ad4300a79_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b27ad4300a79_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b27ad4300a79_29 e k s h, applicable check_b27ad4300a79_29 e k s h⟩
example : probes check_b27ad4300a79_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第八条（节选）　禁止在开发区建设下列项目：（一）采用国家和省明令淘汰的落后工艺技术、装备的；（二）生产国家和省明令淘汰产品的；（三）国家和省明令禁止的其他项目。
逐项禁令核对
-/
def check_6acfc96cd556_8 : Rule := ⟨.prohibition, "禁止在开发区建设下列项目：", ["采用国家和省明令淘汰的落后工艺技术、装备的", "生产国家和省明令淘汰产品的", "国家和省明令禁止的其他项目"]⟩
theorem rule_6acfc96cd556_8 (e : Evidence) (k : Nat) (s : String) (h : check_6acfc96cd556_8.items[k]? = some s) :
    (review check_6acfc96cd556_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6acfc96cd556_8 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6acfc96cd556_8 e k s h, applicable check_6acfc96cd556_8 e k s h⟩
example : probes check_6acfc96cd556_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十四条（节选）　任何单位和个人不得有下列违反政府非税收入票据管理的行为：（一）转让、出借、串用、虚开政府非税收入票据；（二）伪造、变造、买卖、擅自销毁政府非税收入票据；（三）使用政府非税收入票据收取政府非税收入以外的其他款项；（四）法律、法规、规章规定的其他禁止行为。
逐项禁令核对
-/
def check_1034aad14dff_34 : Rule := ⟨.prohibition, "任何单位和个人不得有下列违反政府非税收入票据管理的行为：", ["转让、出借、串用、虚开政府非税收入票据", "伪造、变造、买卖、擅自销毁政府非税收入票据", "使用政府非税收入票据收取政府非税收入以外的其他款项", "法律、法规、规章规定的其他禁止行为"]⟩
theorem rule_1034aad14dff_34 (e : Evidence) (k : Nat) (s : String) (h : check_1034aad14dff_34.items[k]? = some s) :
    (review check_1034aad14dff_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1034aad14dff_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1034aad14dff_34 e k s h, applicable check_1034aad14dff_34 e k s h⟩
example : probes check_1034aad14dff_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第九条（节选）　旅游者在旅游活动中享有下列权利：（一）对旅游经营者的资质、相关旅游产品和服务及价格享有真实、完整的知情权；（二）自主选择旅游经营者及服务方式，自主选择旅游项目和商品，拒绝旅游经营者的强制交易行为；（三）要求旅游经营者依法签订书面合同并全面履行合同；（四）人身、财产安全和卫生条件得到保障；（五）人格尊严、风俗习惯和宗教信仰依法得到尊重，个人信息依法得到保护；（六）合法权益受到损害时，有依法获得赔偿的权利；（七）法律、法规规定或者旅游合同约定的其他权利。
逐项权利核对
-/
def check_d2e73a7c2a80_9 : Rule := ⟨.right, "旅游者在旅游活动中享有下列权利：", ["对旅游经营者的资质、相关旅游产品和服务及价格享有真实、完整的知情权", "自主选择旅游经营者及服务方式，自主选择旅游项目和商品，拒绝旅游经营者的强制交易行为", "要求旅游经营者依法签订书面合同并全面履行合同", "人身、财产安全和卫生条件得到保障", "人格尊严、风俗习惯和宗教信仰依法得到尊重，个人信息依法得到保护", "合法权益受到损害时，有依法获得赔偿的权利", "法律、法规规定或者旅游合同约定的其他权利"]⟩
theorem rule_d2e73a7c2a80_9 (e : Evidence) (k : Nat) (s : String) (h : check_d2e73a7c2a80_9.items[k]? = some s) :
    (review check_d2e73a7c2a80_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d2e73a7c2a80_9 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_d2e73a7c2a80_9 e k s h, applicable check_d2e73a7c2a80_9 e k s h⟩
example : probes check_d2e73a7c2a80_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十三条（节选）　县级以上人民政府应当优先推进下列机构、场所的无障碍设施改造：（一）特殊教育、康复、社会福利、养老、残疾人服务等机构；（二）国家机关、事业单位、基层社区面向公众的政务大厅、便民服务中心等公共服务场所；（三）城市主干路及其附属的人行天桥、人行地下通道等设施以及广场、公园、绿地等公共场所；（四）学校、医院、体育场馆、图书馆、博物馆、文化馆、科技馆等公共服务场所；（五）机场、车站、轨道交通、客运码头等公共交通服务场所；（六）与残疾人、老年人生活和工作密切相关的其他机构和场所。
逐项履行核对
-/
def check_5a223fca4f85_13 : Rule := ⟨.duty, "县级以上人民政府应当优先推进下列机构、场所的无障碍设施改造：", ["特殊教育、康复、社会福利、养老、残疾人服务等机构", "国家机关、事业单位、基层社区面向公众的政务大厅、便民服务中心等公共服务场所", "城市主干路及其附属的人行天桥、人行地下通道等设施以及广场、公园、绿地等公共场所", "学校、医院、体育场馆、图书馆、博物馆、文化馆、科技馆等公共服务场所", "机场、车站、轨道交通、客运码头等公共交通服务场所", "与残疾人、老年人生活和工作密切相关的其他机构和场所"]⟩
theorem rule_5a223fca4f85_13 (e : Evidence) (k : Nat) (s : String) (h : check_5a223fca4f85_13.items[k]? = some s) :
    (review check_5a223fca4f85_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5a223fca4f85_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5a223fca4f85_13 e k s h, applicable check_5a223fca4f85_13 e k s h⟩
example : probes check_5a223fca4f85_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十条（节选）　任何单位和个人不得有下列假冒授权品种的行为：（一）使用伪造的新品种权证书与权号；（二）使用已经被终止或者被宣告无效新品种权的证书、权号；（三）以非授权品种冒充授权品种；（四）以此种授权品种冒充他种授权品种；（五）其他足以使他人将非授权品种误认为授权品种的行为。
逐项禁令核对
-/
def check_061885a49bbc_20 : Rule := ⟨.prohibition, "任何单位和个人不得有下列假冒授权品种的行为：", ["使用伪造的新品种权证书与权号", "使用已经被终止或者被宣告无效新品种权的证书、权号", "以非授权品种冒充授权品种", "以此种授权品种冒充他种授权品种", "其他足以使他人将非授权品种误认为授权品种的行为"]⟩
theorem rule_061885a49bbc_20 (e : Evidence) (k : Nat) (s : String) (h : check_061885a49bbc_20.items[k]? = some s) :
    (review check_061885a49bbc_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_061885a49bbc_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_061885a49bbc_20 e k s h, applicable check_061885a49bbc_20 e k s h⟩
example : probes check_061885a49bbc_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二十六条（节选）　任何单位和个人不得从事下列活动：（一）违反规定采伐公益林区域内的天然阔叶林；（二）违反规定利用天然阔叶林烧制木炭；（三）违反技术规程采割松脂；（四）毁林开垦、采石、采砂、取土、种果以及其他毁林行为。
逐项禁令核对
-/
def check_793c1186639c_26 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列活动：", ["违反规定采伐公益林区域内的天然阔叶林", "违反规定利用天然阔叶林烧制木炭", "违反技术规程采割松脂", "毁林开垦、采石、采砂、取土、种果以及其他毁林行为"]⟩
theorem rule_793c1186639c_26 (e : Evidence) (k : Nat) (s : String) (h : check_793c1186639c_26.items[k]? = some s) :
    (review check_793c1186639c_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_793c1186639c_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_793c1186639c_26 e k s h, applicable check_793c1186639c_26 e k s h⟩
example : probes check_793c1186639c_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十二条（节选）　武夷山国家公园管理机构依法开展监督检查工作，有权采取下列措施：（一）责令停止违法行为；（二）对相关人员进行询问并制作笔录；（三）进入相关场所进行现场检查，对相关设施设备、交通工具等进行查验；（四）查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存；（五）查封、扣押有证据证明来源非法的物品以及从事破坏资源活动的工具、设施设备或者财物；（六）查封与违法活动有关的场所。
逐项权利核对
-/
def check_48e7f3ed55fa_32 : Rule := ⟨.right, "武夷山国家公园管理机构依法开展监督检查工作，有权采取下列措施：", ["责令停止违法行为", "对相关人员进行询问并制作笔录", "进入相关场所进行现场检查，对相关设施设备、交通工具等进行查验", "查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存", "查封、扣押有证据证明来源非法的物品以及从事破坏资源活动的工具、设施设备或者财物", "查封与违法活动有关的场所"]⟩
theorem rule_48e7f3ed55fa_32 (e : Evidence) (k : Nat) (s : String) (h : check_48e7f3ed55fa_32.items[k]? = some s) :
    (review check_48e7f3ed55fa_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_48e7f3ed55fa_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_48e7f3ed55fa_32 e k s h, applicable check_48e7f3ed55fa_32 e k s h⟩
example : probes check_48e7f3ed55fa_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第十三条（节选）　县级以上人民政府在核发国家所有水域、滩涂的养殖证时，应当优先安排下列当地渔业生产者从事水产养殖：（一）以水域、滩涂从事水产养殖为主要生活来源的；（二）因渔业产业结构调整，由捕捞业转产从事养殖业的；（三）因养殖水域、滩涂利用规划调整，需要另行安排养殖水域、滩涂从事水产养殖的。
逐项履行核对
-/
def check_1aa3b7c3a431_13 : Rule := ⟨.duty, "县级以上人民政府在核发国家所有水域、滩涂的养殖证时，应当优先安排下列当地渔业生产者从事水产养殖：", ["以水域、滩涂从事水产养殖为主要生活来源的", "因渔业产业结构调整，由捕捞业转产从事养殖业的", "因养殖水域、滩涂利用规划调整，需要另行安排养殖水域、滩涂从事水产养殖的"]⟩
theorem rule_1aa3b7c3a431_13 (e : Evidence) (k : Nat) (s : String) (h : check_1aa3b7c3a431_13.items[k]? = some s) :
    (review check_1aa3b7c3a431_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1aa3b7c3a431_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1aa3b7c3a431_13 e k s h, applicable check_1aa3b7c3a431_13 e k s h⟩
example : probes check_1aa3b7c3a431_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三十条（节选）　禁止在重要湿地范围内从事下列活动：（一）非法围（开）垦、填埋湿地，排放湿地水资源，或者修建阻水、排水设施；（二）擅自采砂、采矿、挖塘、揭取草皮；（三）向湿地及周边区域排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在湿地最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物；（四）破坏鱼类等水生动物洄游通道，采用炸鱼、电鱼、毒鱼、耙网、定置网、机动底拖网等破坏渔业资源的方式和渔具捕捞鱼类、螺蚌及其他水生动物，或者在禁渔区、禁渔期内进行捕捞；（五）采用天网、投毒、强光、仿声等方式非法猎捕以及非法出售、收购、运输、携带候鸟及其他受保护的野生动物；（六）擅自新建建筑物和构筑物；（七）破坏重要湿地保护监测设施及场地；（八）其他破坏重要湿地的行为。
逐项禁令核对
-/
def check_017f367cf7cb_30 : Rule := ⟨.prohibition, "禁止在重要湿地范围内从事下列活动：", ["非法围（开）垦、填埋湿地，排放湿地水资源，或者修建阻水、排水设施", "擅自采砂、采矿、挖塘、揭取草皮", "向湿地及周边区域排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在湿地最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物", "破坏鱼类等水生动物洄游通道，采用炸鱼、电鱼、毒鱼、耙网、定置网、机动底拖网等破坏渔业资源的方式和渔具捕捞鱼类、螺蚌及其他水生动物，或者在禁渔区、禁渔期内进行捕捞", "采用天网、投毒、强光、仿声等方式非法猎捕以及非法出售、收购、运输、携带候鸟及其他受保护的野生动物", "擅自新建建筑物和构筑物", "破坏重要湿地保护监测设施及场地", "其他破坏重要湿地的行为"]⟩
theorem rule_017f367cf7cb_30 (e : Evidence) (k : Nat) (s : String) (h : check_017f367cf7cb_30.items[k]? = some s) :
    (review check_017f367cf7cb_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_017f367cf7cb_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_017f367cf7cb_30 e k s h, applicable check_017f367cf7cb_30 e k s h⟩
example : probes check_017f367cf7cb_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第九条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）遵守国家和省有关房屋装饰装修的规定；（五）按照国家有关规定交纳专项维修资金；（六）按时交纳物业服务费用；（七）法律、法规规定的其他义务。
逐项分工核对
-/
def check_6f620ce6e5e2_9 : Rule := ⟨.responsibility, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "遵守国家和省有关房屋装饰装修的规定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_6f620ce6e5e2_9 (e : Evidence) (k : Nat) (s : String) (h : check_6f620ce6e5e2_9.items[k]? = some s) :
    (review check_6f620ce6e5e2_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f620ce6e5e2_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6f620ce6e5e2_9 e k s h, applicable check_6f620ce6e5e2_9 e k s h⟩
example : probes check_6f620ce6e5e2_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二十六条（节选）　县级以上人民政府统计机构在调查统计违法行为或者核查统计数据时，有权采取下列措施：（一）发出统计检查查询书，向检查对象查询有关事项；（二）要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（三）就与检查有关的事项询问有关人员；（四）进入检查对象的业务场所和统计数据处理信息系统进行检查、核对；（五）经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（六）对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制。
逐项权利核对
-/
def check_a56f8a6a5c0d_26 : Rule := ⟨.right, "县级以上人民政府统计机构在调查统计违法行为或者核查统计数据时，有权采取下列措施：", ["发出统计检查查询书，向检查对象查询有关事项", "要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "就与检查有关的事项询问有关人员", "进入检查对象的业务场所和统计数据处理信息系统进行检查、核对", "经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制"]⟩
theorem rule_a56f8a6a5c0d_26 (e : Evidence) (k : Nat) (s : String) (h : check_a56f8a6a5c0d_26.items[k]? = some s) :
    (review check_a56f8a6a5c0d_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a56f8a6a5c0d_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a56f8a6a5c0d_26 e k s h, applicable check_a56f8a6a5c0d_26 e k s h⟩
example : probes check_a56f8a6a5c0d_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十三条（节选）　申请设立考核鉴定机构的，应当依照本条例第八条、第九条的规定，向有相应许可权限的劳动保障行政部门提交下列材料：（一）申请书，内容包括申请人名称、地址、拟考核鉴定的职业范围和等级等；（二）场地产权证明或者租赁合同（租赁意向书），设备、检测仪器和设施的目录及证明材料；（三）管理人员、考评人员的有关证明材料；（四）管理办法、考核鉴定工作制度和工作流程。
逐项履行核对
-/
def check_1ca409835cf5_13 : Rule := ⟨.duty, "申请设立考核鉴定机构的，应当依照本条例第八条、第九条的规定，向有相应许可权限的劳动保障行政部门提交下列材料：", ["申请书，内容包括申请人名称、地址、拟考核鉴定的职业范围和等级等", "场地产权证明或者租赁合同（租赁意向书），设备、检测仪器和设施的目录及证明材料", "管理人员、考评人员的有关证明材料", "管理办法、考核鉴定工作制度和工作流程"]⟩
theorem rule_1ca409835cf5_13 (e : Evidence) (k : Nat) (s : String) (h : check_1ca409835cf5_13.items[k]? = some s) :
    (review check_1ca409835cf5_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ca409835cf5_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ca409835cf5_13 e k s h, applicable check_1ca409835cf5_13 e k s h⟩
example : probes check_1ca409835cf5_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十七条（节选）　市场监督管理部门在进行计量监督检查时，有权依法采取下列措施：（一）询问有关当事人和证人；（二）进入生产、经营场地和产（商）品存放地检查、抽取样品；（三）查阅、复制与被监督的计量活动有关的支票、发票、账册、合同、凭证、文件、业务函电等资料；（四）使用录音、照相、摄像等技术手段取得所需的证据材料；（五）在证据可能灭失或者以后难以取得的情况下，依法采取登记保存措施。
逐项权利核对
-/
def check_43fb2cfbb66b_27 : Rule := ⟨.right, "市场监督管理部门在进行计量监督检查时，有权依法采取下列措施：", ["询问有关当事人和证人", "进入生产、经营场地和产（商）品存放地检查、抽取样品", "查阅、复制与被监督的计量活动有关的支票、发票、账册、合同、凭证、文件、业务函电等资料", "使用录音、照相、摄像等技术手段取得所需的证据材料", "在证据可能灭失或者以后难以取得的情况下，依法采取登记保存措施"]⟩
theorem rule_43fb2cfbb66b_27 (e : Evidence) (k : Nat) (s : String) (h : check_43fb2cfbb66b_27.items[k]? = some s) :
    (review check_43fb2cfbb66b_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_43fb2cfbb66b_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_43fb2cfbb66b_27 e k s h, applicable check_43fb2cfbb66b_27 e k s h⟩
example : probes check_43fb2cfbb66b_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十二条（节选）　用于租赁的车辆应当符合下列要求:（一）车辆号牌、行驶证齐全有效;（二）已按照国家规定办理相应的保险;（三）随车配备有效的车用灭火器、故障车警示标志牌和必要的维修工具；（四）九座以下的客运车辆。
逐项履行核对
-/
def check_27675f8628bd_52 : Rule := ⟨.duty, "用于租赁的车辆应当符合下列要求:", ["车辆号牌、行驶证齐全有效", "已按照国家规定办理相应的保险", "随车配备有效的车用灭火器、故障车警示标志牌和必要的维修工具", "九座以下的客运车辆"]⟩
theorem rule_27675f8628bd_52 (e : Evidence) (k : Nat) (s : String) (h : check_27675f8628bd_52.items[k]? = some s) :
    (review check_27675f8628bd_52 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_27675f8628bd_52 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_27675f8628bd_52 e k s h, applicable check_27675f8628bd_52 e k s h⟩
example : probes check_27675f8628bd_52 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三十条（节选）　代表性传承人享有下列权利：（一）开展传艺、技艺展示、艺术创作、讲学及学术研究等活动；（二）按照有关规定享受传承补贴；（三）开展传承活动有困难的，可以向文化主管部门申请扶持；（四）其他与非物质文化遗产保护、保存相关的权利。
逐项权利核对
-/
def check_116bace29055_30 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["开展传艺、技艺展示、艺术创作、讲学及学术研究等活动", "按照有关规定享受传承补贴", "开展传承活动有困难的，可以向文化主管部门申请扶持", "其他与非物质文化遗产保护、保存相关的权利"]⟩
theorem rule_116bace29055_30 (e : Evidence) (k : Nat) (s : String) (h : check_116bace29055_30.items[k]? = some s) :
    (review check_116bace29055_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_116bace29055_30 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_116bace29055_30 e k s h, applicable check_116bace29055_30 e k s h⟩
example : probes check_116bace29055_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十四条（节选）　禁止在龙虎山风景名胜区泸溪河水域进行下列活动：（一）围、填、堵、塞干流或者改变河道；（二）向水体排放或者倾倒油类、酸液、碱液、剧毒废液、可溶性剧毒废渣，或者在水体清洗装贮过该类物品的容器、车辆；（三）使用燃油机动船从事经营活动。
逐项禁令核对
-/
def check_f49e4e0b1b01_24 : Rule := ⟨.prohibition, "禁止在龙虎山风景名胜区泸溪河水域进行下列活动：", ["围、填、堵、塞干流或者改变河道", "向水体排放或者倾倒油类、酸液、碱液、剧毒废液、可溶性剧毒废渣，或者在水体清洗装贮过该类物品的容器、车辆", "使用燃油机动船从事经营活动"]⟩
theorem rule_f49e4e0b1b01_24 (e : Evidence) (k : Nat) (s : String) (h : check_f49e4e0b1b01_24.items[k]? = some s) :
    (review check_f49e4e0b1b01_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f49e4e0b1b01_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f49e4e0b1b01_24 e k s h, applicable check_f49e4e0b1b01_24 e k s h⟩
example : probes check_f49e4e0b1b01_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
