import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第九条（节选）　用人单位组织开展继续教育活动或者参加本行业组织的继续教育活动，应当履行下列职责:（一）执行继续教育的有关法律、法规；（二）制定本单位继续教育计划并组织实施;（三）保障专业技术人员参加继续教育的时间、经费和依法享有的其他权益;（四）建立继续教育登记管理制度，记录、认定专业技术人员接受继续教育的学习情况，上报有关统计资料；（五）接受人力资源和社会保障部门以及有关业务主管部门、行业组织的指导和监督。
逐项履行核对
-/
def check_01d800fe30f9_9 : Rule := ⟨.duty, "用人单位组织开展继续教育活动或者参加本行业组织的继续教育活动，应当履行下列职责:", ["执行继续教育的有关法律、法规", "制定本单位继续教育计划并组织实施", "保障专业技术人员参加继续教育的时间、经费和依法享有的其他权益", "建立继续教育登记管理制度，记录、认定专业技术人员接受继续教育的学习情况，上报有关统计资料", "接受人力资源和社会保障部门以及有关业务主管部门、行业组织的指导和监督"]⟩
theorem rule_01d800fe30f9_9 (e : Evidence) (k : Nat) (s : String) (h : check_01d800fe30f9_9.items[k]? = some s) :
    (review check_01d800fe30f9_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_01d800fe30f9_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_01d800fe30f9_9 e k s h, applicable check_01d800fe30f9_9 e k s h⟩
example : probes check_01d800fe30f9_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十八条（节选）　读者在公共图书馆内享有下列权利：（一）平等获取信息和知识；（二）免费、平等获得公共图书馆基本服务；（三）向文化主管部门或者公共图书馆提出建议和意见，并及时获得回复；（四）依照有关规定获得公共图书馆提供的其他服务。
逐项权利核对
-/
def check_096982c4a34c_38 : Rule := ⟨.right, "读者在公共图书馆内享有下列权利：", ["平等获取信息和知识", "免费、平等获得公共图书馆基本服务", "向文化主管部门或者公共图书馆提出建议和意见，并及时获得回复", "依照有关规定获得公共图书馆提供的其他服务"]⟩
theorem rule_096982c4a34c_38 (e : Evidence) (k : Nat) (s : String) (h : check_096982c4a34c_38.items[k]? = some s) :
    (review check_096982c4a34c_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_096982c4a34c_38 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_096982c4a34c_38 e k s h, applicable check_096982c4a34c_38 e k s h⟩
example : probes check_096982c4a34c_38 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六十二条（节选）　车辆驾驶人员或者同乘人员不得有下列妨碍收费管理秩序的行为：（一）拒交、逃交、少交车辆通行费；（二）强行冲卡；（三）故意堵塞收费道口；（四）侮辱、威胁、殴打收费人员；（五）破坏收费设施设备、干扰收费系统正常运行；（六）屏蔽、调换通行介质或者使用伪造的通行介质；（七）使用伪造、变造的通行费优惠证明文件；（八）冒充享受通行费减免政策车辆；（九）其他妨碍公路收费管理秩序的行为。
逐项禁令核对
-/
def check_85b302223cfa_62 : Rule := ⟨.prohibition, "车辆驾驶人员或者同乘人员不得有下列妨碍收费管理秩序的行为：", ["拒交、逃交、少交车辆通行费", "强行冲卡", "故意堵塞收费道口", "侮辱、威胁、殴打收费人员", "破坏收费设施设备、干扰收费系统正常运行", "屏蔽、调换通行介质或者使用伪造的通行介质", "使用伪造、变造的通行费优惠证明文件", "冒充享受通行费减免政策车辆", "其他妨碍公路收费管理秩序的行为"]⟩
theorem rule_85b302223cfa_62 (e : Evidence) (k : Nat) (s : String) (h : check_85b302223cfa_62.items[k]? = some s) :
    (review check_85b302223cfa_62 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85b302223cfa_62 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_85b302223cfa_62 e k s h, applicable check_85b302223cfa_62 e k s h⟩
example : probes check_85b302223cfa_62 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六十八条（节选）　县级以上人民政府交通运输主管部门及其所属机构依法履行下列公路管理职责：（一）宣传、贯彻公路法律法规；（二）保护公路路产，维护公路路权；（三）监督管理公路建设工程质量安全；（四）管理公路用地和公路建筑控制区；（五）维持公路养护作业和收费现场秩序；（六）实施在建公路的路政管理；（七）实施公路巡查，监督管理公路状况和服务区服务经营活动；（八）依法查处公路违法行为；（九）法律、行政法规规定的其他职责。
逐项分工核对
-/
def check_85b302223cfa_68 : Rule := ⟨.responsibility, "县级以上人民政府交通运输主管部门及其所属机构依法履行下列公路管理职责：", ["宣传、贯彻公路法律法规", "保护公路路产，维护公路路权", "监督管理公路建设工程质量安全", "管理公路用地和公路建筑控制区", "维持公路养护作业和收费现场秩序", "实施在建公路的路政管理", "实施公路巡查，监督管理公路状况和服务区服务经营活动", "依法查处公路违法行为", "法律、行政法规规定的其他职责"]⟩
theorem rule_85b302223cfa_68 (e : Evidence) (k : Nat) (s : String) (h : check_85b302223cfa_68.items[k]? = some s) :
    (review check_85b302223cfa_68 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85b302223cfa_68 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_85b302223cfa_68 e k s h, applicable check_85b302223cfa_68 e k s h⟩
example : probes check_85b302223cfa_68 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十八条（节选）　县级以上人民政府应急管理部门按照分类分级监督管理的要求，履行下列综合监督管理职责：（一）综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息；（二）编制安全生产年度监督检查计划；（三）组织实施本级人民政府对本级有关部门和下级人民政府的安全生产工作综合考核；（四）组织实施本行政区域内安全生产综合督查和专项检查；（五）发现事故隐患及时处理；（六）法律法规规定的其他职责。
逐项分工核对
-/
def check_2c9bd9d35166_48 : Rule := ⟨.responsibility, "县级以上人民政府应急管理部门按照分类分级监督管理的要求，履行下列综合监督管理职责：", ["综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息", "编制安全生产年度监督检查计划", "组织实施本级人民政府对本级有关部门和下级人民政府的安全生产工作综合考核", "组织实施本行政区域内安全生产综合督查和专项检查", "发现事故隐患及时处理", "法律法规规定的其他职责"]⟩
theorem rule_2c9bd9d35166_48 (e : Evidence) (k : Nat) (s : String) (h : check_2c9bd9d35166_48.items[k]? = some s) :
    (review check_2c9bd9d35166_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2c9bd9d35166_48 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_2c9bd9d35166_48 e k s h, applicable check_2c9bd9d35166_48 e k s h⟩
example : probes check_2c9bd9d35166_48 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第四条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_261e897a005c_4 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_261e897a005c_4 (e : Evidence) (k : Nat) (s : String) (h : check_261e897a005c_4.items[k]? = some s) :
    (review check_261e897a005c_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_261e897a005c_4 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_261e897a005c_4 e k s h, applicable check_261e897a005c_4 e k s h⟩
example : probes check_261e897a005c_4 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十条（节选）　罢免代表应当以书面方式提出，写明下列内容：（一）被罢免代表的姓名，选举单位或者原选区；（二）罢免代表的理由；（三）提出者或者单位。
逐项履行核对
-/
def check_c41837ddbaee_50 : Rule := ⟨.duty, "罢免代表应当以书面方式提出，写明下列内容：", ["被罢免代表的姓名，选举单位或者原选区", "罢免代表的理由", "提出者或者单位"]⟩
theorem rule_c41837ddbaee_50 (e : Evidence) (k : Nat) (s : String) (h : check_c41837ddbaee_50.items[k]? = some s) :
    (review check_c41837ddbaee_50 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c41837ddbaee_50 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c41837ddbaee_50 e k s h, applicable check_c41837ddbaee_50 e k s h⟩
example : probes check_c41837ddbaee_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第十二条（节选）　建筑工程应当依法发包并具备下列条件：（一）有项目法人或者管理机构；（二）已取得建设项目规划许可；（三）有满足工程发包所需的资料和文件；（四）法律、法规规定的其他条件。
逐项履行核对
-/
def check_29f5b95a65f5_12 : Rule := ⟨.duty, "建筑工程应当依法发包并具备下列条件：", ["有项目法人或者管理机构", "已取得建设项目规划许可", "有满足工程发包所需的资料和文件", "法律、法规规定的其他条件"]⟩
theorem rule_29f5b95a65f5_12 (e : Evidence) (k : Nat) (s : String) (h : check_29f5b95a65f5_12.items[k]? = some s) :
    (review check_29f5b95a65f5_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29f5b95a65f5_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_29f5b95a65f5_12 e k s h, applicable check_29f5b95a65f5_12 e k s h⟩
example : probes check_29f5b95a65f5_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十一条（节选）　招标人或者招标代理机构、公共资源交易平台运行服务机构不得有下列影响公平竞争的行为：（一）在开标前将投标情况告知投标人、潜在投标人，或者泄露标底；（二）提前确定中标人；（三）为投标人撤换、更改投标文件；（四）索取、收受投标人和潜在投标人的贿赂及其他利益；（五）法律、法规规定的其他影响公平竞争的行为。
逐项禁令核对
-/
def check_bbe0c75b8c95_21 : Rule := ⟨.prohibition, "招标人或者招标代理机构、公共资源交易平台运行服务机构不得有下列影响公平竞争的行为：", ["在开标前将投标情况告知投标人、潜在投标人，或者泄露标底", "提前确定中标人", "为投标人撤换、更改投标文件", "索取、收受投标人和潜在投标人的贿赂及其他利益", "法律、法规规定的其他影响公平竞争的行为"]⟩
theorem rule_bbe0c75b8c95_21 (e : Evidence) (k : Nat) (s : String) (h : check_bbe0c75b8c95_21.items[k]? = some s) :
    (review check_bbe0c75b8c95_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bbe0c75b8c95_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bbe0c75b8c95_21 e k s h, applicable check_bbe0c75b8c95_21 e k s h⟩
example : probes check_bbe0c75b8c95_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十二条（节选）　投标人不得有下列以他人名义投标的行为:（一）挂靠有资质单位并以其名义投标；（二）通过受让或者租借等方式从其他单位获取资格、资质证书投标；（三）以现金或者支票形式提交的投标保证金不是从投标人基本账户转出；（四）法律、法规规定的其他以他人名义投标的行为。
逐项禁令核对
-/
def check_bbe0c75b8c95_22 : Rule := ⟨.prohibition, "投标人不得有下列以他人名义投标的行为:", ["挂靠有资质单位并以其名义投标", "通过受让或者租借等方式从其他单位获取资格、资质证书投标", "以现金或者支票形式提交的投标保证金不是从投标人基本账户转出", "法律、法规规定的其他以他人名义投标的行为"]⟩
theorem rule_bbe0c75b8c95_22 (e : Evidence) (k : Nat) (s : String) (h : check_bbe0c75b8c95_22.items[k]? = some s) :
    (review check_bbe0c75b8c95_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bbe0c75b8c95_22 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bbe0c75b8c95_22 e k s h, applicable check_bbe0c75b8c95_22 e k s h⟩
example : probes check_bbe0c75b8c95_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十六条（节选）　省、市（州）人民政府标准化行政主管部门应当组织对地方标准内容进行技术审查，主要包括下列事项：（一）是否符合法律、行政法规规定，以及地方标准的制定事项范围；（二）技术要求是否具有安全性、适用性、先进性，且不低于强制性国家标准的相关技术要求，并与有关标准协调配套；（三）是否妥善处理分歧意见；（四）需要技术审查的其他事项。
逐项履行核对
-/
def check_b3cc62ac21d0_16 : Rule := ⟨.duty, "省、市（州）人民政府标准化行政主管部门应当组织对地方标准内容进行技术审查，主要包括下列事项：", ["是否符合法律、行政法规规定，以及地方标准的制定事项范围", "技术要求是否具有安全性、适用性、先进性，且不低于强制性国家标准的相关技术要求，并与有关标准协调配套", "是否妥善处理分歧意见", "需要技术审查的其他事项"]⟩
theorem rule_b3cc62ac21d0_16 (e : Evidence) (k : Nat) (s : String) (h : check_b3cc62ac21d0_16.items[k]? = some s) :
    (review check_b3cc62ac21d0_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b3cc62ac21d0_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b3cc62ac21d0_16 e k s h, applicable check_b3cc62ac21d0_16 e k s h⟩
example : probes check_b3cc62ac21d0_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十四条（节选）　申请法律援助应当向法律援助机构提出书面申请，填写申请表并提交下列材料：（一）居民身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；（二）经济困难状况说明及个人诚信承诺；（三）与申请法律援助事项相关的材料。
逐项履行核对
-/
def check_a6b504e9dcdb_14 : Rule := ⟨.duty, "申请法律援助应当向法律援助机构提出书面申请，填写申请表并提交下列材料：", ["居民身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明", "经济困难状况说明及个人诚信承诺", "与申请法律援助事项相关的材料"]⟩
theorem rule_a6b504e9dcdb_14 (e : Evidence) (k : Nat) (s : String) (h : check_a6b504e9dcdb_14.items[k]? = some s) :
    (review check_a6b504e9dcdb_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a6b504e9dcdb_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a6b504e9dcdb_14 e k s h, applicable check_a6b504e9dcdb_14 e k s h⟩
example : probes check_a6b504e9dcdb_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第二十条（节选）　受援人在法律援助过程中享有下列权利：（一）向法律援助机构、法律援助人员了解法律援助事项的办理情况；（二）对法律援助机构、法律援助人员未依法履行职责的，可以向司法行政部门投诉，并可以请求法律援助机构更换法律援助人员。
逐项权利核对
-/
def check_a6b504e9dcdb_20 : Rule := ⟨.right, "受援人在法律援助过程中享有下列权利：", ["向法律援助机构、法律援助人员了解法律援助事项的办理情况", "对法律援助机构、法律援助人员未依法履行职责的，可以向司法行政部门投诉，并可以请求法律援助机构更换法律援助人员"]⟩
theorem rule_a6b504e9dcdb_20 (e : Evidence) (k : Nat) (s : String) (h : check_a6b504e9dcdb_20.items[k]? = some s) :
    (review check_a6b504e9dcdb_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a6b504e9dcdb_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a6b504e9dcdb_20 e k s h, applicable check_a6b504e9dcdb_20 e k s h⟩
example : probes check_a6b504e9dcdb_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十三条（节选）　有关行政部门在保护消费者权益时，依法行使下列职权:（一）对当事人涉嫌侵害消费者合法权益的违法销售活动的场所实施现场检查;（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的违法销售和服务活动有关的情况;（三）查阅、复制当事人有关的合同、发票、账簿以及其他有关资料;（四）对危害消费者人身、财产安全的商品、设备及设施予以查封或者扣押;（五）对侵害消费者合法权益的违法行为进行查处。
逐项职权核对
-/
def check_f0d85173c229_53 : Rule := ⟨.power, "有关行政部门在保护消费者权益时，依法行使下列职权:", ["对当事人涉嫌侵害消费者合法权益的违法销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的违法销售和服务活动有关的情况", "查阅、复制当事人有关的合同、发票、账簿以及其他有关资料", "对危害消费者人身、财产安全的商品、设备及设施予以查封或者扣押", "对侵害消费者合法权益的违法行为进行查处"]⟩
theorem rule_f0d85173c229_53 (e : Evidence) (k : Nat) (s : String) (h : check_f0d85173c229_53.items[k]? = some s) :
    (review check_f0d85173c229_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0d85173c229_53 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_f0d85173c229_53 e k s h, applicable check_f0d85173c229_53 e k s h⟩
example : probes check_f0d85173c229_53 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十五条（节选）　消费者协会依法履行下列公益性职责：（一）宣传保护消费者合法权益的法律、法规，开展消费知识教育，向消费者提供消费信息和法律服务，引导文明、健康、节约资源和保护环境的消费方式；（二）参与制定有关消费者权益的地方性法规、政府规章和强制性标准；（三）参与有关行政部门对商品和服务的监督、检查，对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、比较和分析；（四）向有关行政部门、经营者、行业协会反映、查询，提出建议；（五）按照地域管辖、就近便民的原则受理消费者的投诉，对投诉事项进行调查、调解，或者提出意见转送有关部门和单位处理；（六）投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当告知鉴定意见；（七）对损害消费者合法权益的行为，支持消费者申请仲裁、提起诉讼，或者通过大众传播媒介予以揭露、批评、劝谕；（八）参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会；（九）推动跨境消费争议解决、信息互通共享。
逐项分工核对
-/
def check_f0d85173c229_55 : Rule := ⟨.responsibility, "消费者协会依法履行下列公益性职责：", ["宣传保护消费者合法权益的法律、法规，开展消费知识教育，向消费者提供消费信息和法律服务，引导文明、健康、节约资源和保护环境的消费方式", "参与制定有关消费者权益的地方性法规、政府规章和强制性标准", "参与有关行政部门对商品和服务的监督、检查，对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、比较和分析", "向有关行政部门、经营者、行业协会反映、查询，提出建议", "按照地域管辖、就近便民的原则受理消费者的投诉，对投诉事项进行调查、调解，或者提出意见转送有关部门和单位处理", "投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当告知鉴定意见", "对损害消费者合法权益的行为，支持消费者申请仲裁、提起诉讼，或者通过大众传播媒介予以揭露、批评、劝谕", "参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会", "推动跨境消费争议解决、信息互通共享"]⟩
theorem rule_f0d85173c229_55 (e : Evidence) (k : Nat) (s : String) (h : check_f0d85173c229_55.items[k]? = some s) :
    (review check_f0d85173c229_55 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0d85173c229_55 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f0d85173c229_55 e k s h, applicable check_f0d85173c229_55 e k s h⟩
example : probes check_f0d85173c229_55 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第七条（节选）　价格认定机构在涉案财物价格认定活动中不得有下列行为:（一）出具虚假的价格认定结论书；（二）收受、索取当事人财物或者牟取其他不正当利益；（三）法律、法规和国家有关规定禁止的其他行为。
逐项禁令核对
-/
def check_1aced5cf45ae_7 : Rule := ⟨.prohibition, "价格认定机构在涉案财物价格认定活动中不得有下列行为:", ["出具虚假的价格认定结论书", "收受、索取当事人财物或者牟取其他不正当利益", "法律、法规和国家有关规定禁止的其他行为"]⟩
theorem rule_1aced5cf45ae_7 (e : Evidence) (k : Nat) (s : String) (h : check_1aced5cf45ae_7.items[k]? = some s) :
    (review check_1aced5cf45ae_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1aced5cf45ae_7 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1aced5cf45ae_7 e k s h, applicable check_1aced5cf45ae_7 e k s h⟩
example : probes check_1aced5cf45ae_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第八条（节选）　烟草专卖行政主管部门在开展执法或者联合执法过程中，可以行使下列职权：（一）对生产、销售、存储、运输烟草专卖品的违法行为进行处理；（二）询问违法案件的当事人、嫌疑人和证人；（三）查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料；（四）检查违法案件当事人的经营场所，依法对违法生产或者经营的烟草专卖品进行处理。
逐项职权核对
-/
def check_a0dd52356138_8 : Rule := ⟨.power, "烟草专卖行政主管部门在开展执法或者联合执法过程中，可以行使下列职权：", ["对生产、销售、存储、运输烟草专卖品的违法行为进行处理", "询问违法案件的当事人、嫌疑人和证人", "查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料", "检查违法案件当事人的经营场所，依法对违法生产或者经营的烟草专卖品进行处理"]⟩
theorem rule_a0dd52356138_8 (e : Evidence) (k : Nat) (s : String) (h : check_a0dd52356138_8.items[k]? = some s) :
    (review check_a0dd52356138_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a0dd52356138_8 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a0dd52356138_8 e k s h, applicable check_a0dd52356138_8 e k s h⟩
example : probes check_a0dd52356138_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第二十一条（节选）　政府法制工作机构对被监督事项进行调查时，有权采取下列方式：（一）调阅行政执法案卷和其他有关材料；（二）询问行政执法机关有关人员、行政管理相对人和知情人；（三）委托鉴定、评估、检测和勘验；（四）组织有关机构、专家论证和咨询；（五）召开听证会。
逐项权利核对
-/
def check_36cd3de60d74_21 : Rule := ⟨.right, "政府法制工作机构对被监督事项进行调查时，有权采取下列方式：", ["调阅行政执法案卷和其他有关材料", "询问行政执法机关有关人员、行政管理相对人和知情人", "委托鉴定、评估、检测和勘验", "组织有关机构、专家论证和咨询", "召开听证会"]⟩
theorem rule_36cd3de60d74_21 (e : Evidence) (k : Nat) (s : String) (h : check_36cd3de60d74_21.items[k]? = some s) :
    (review check_36cd3de60d74_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_36cd3de60d74_21 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_36cd3de60d74_21 e k s h, applicable check_36cd3de60d74_21 e k s h⟩
example : probes check_36cd3de60d74_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十五条（节选）　禁止在长城上从事下列活动：（一）取土、取砖（石）、开沟、挖渠；（二）种植、养殖、放牧；（三）刻划、涂污或者擅自攀爬、踩踏；（四）依托长城建造建筑物、构筑物；（五）架设、安装与长城保护无关的设施、设备；（六）驾驶交通工具，或者利用交通工具等跨越长城；（七）展示可能损坏长城的器具；（八）有组织地在未辟为参观游览区的长城段落举行活动；（九）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_3652e865cf0c_15 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["取土、取砖（石）、开沟、挖渠", "种植、养殖、放牧", "刻划、涂污或者擅自攀爬、踩踏", "依托长城建造建筑物、构筑物", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具，或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城段落举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_3652e865cf0c_15 (e : Evidence) (k : Nat) (s : String) (h : check_3652e865cf0c_15.items[k]? = some s) :
    (review check_3652e865cf0c_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3652e865cf0c_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3652e865cf0c_15 e k s h, applicable check_3652e865cf0c_15 e k s h⟩
example : probes check_3652e865cf0c_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二十七条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）传授、展示技艺和开展学术研究；（二）享受传承人补助费；（三）开展传承活动有困难的，向县级以上人民政府文化和旅游主管部门申请扶持；（四）对非物质文化遗产保护工作提出意见、建议；（五）按照师承形式或者其他方式选择培养后继人才。
逐项权利核对
-/
def check_3ff8b573fae6_27 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人享有下列权利：", ["传授、展示技艺和开展学术研究", "享受传承人补助费", "开展传承活动有困难的，向县级以上人民政府文化和旅游主管部门申请扶持", "对非物质文化遗产保护工作提出意见、建议", "按照师承形式或者其他方式选择培养后继人才"]⟩
theorem rule_3ff8b573fae6_27 (e : Evidence) (k : Nat) (s : String) (h : check_3ff8b573fae6_27.items[k]? = some s) :
    (review check_3ff8b573fae6_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3ff8b573fae6_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3ff8b573fae6_27 e k s h, applicable check_3ff8b573fae6_27 e k s h⟩
example : probes check_3ff8b573fae6_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十三条（节选）　编制风景名胜区规划，应当符合国家有关规定并遵循下列原则：（一）统筹局部建设与整体建设、近期发展与远期发展；（二）根据资源禀赋和环境承载能力，合理利用风景名胜资源，促进旅游产业发展；（三）保持景区自然景观、人文景观原有风貌和民族特色，景区各类设施应当与周围环境相协调；（四）严格维护风景名胜区生态平衡和环境质量；（五）科学评价风景名胜资源价值，突出风景名胜区特点。
逐项履行核对
-/
def check_32153ea0e1b6_13 : Rule := ⟨.duty, "编制风景名胜区规划，应当符合国家有关规定并遵循下列原则：", ["统筹局部建设与整体建设、近期发展与远期发展", "根据资源禀赋和环境承载能力，合理利用风景名胜资源，促进旅游产业发展", "保持景区自然景观、人文景观原有风貌和民族特色，景区各类设施应当与周围环境相协调", "严格维护风景名胜区生态平衡和环境质量", "科学评价风景名胜资源价值，突出风景名胜区特点"]⟩
theorem rule_32153ea0e1b6_13 (e : Evidence) (k : Nat) (s : String) (h : check_32153ea0e1b6_13.items[k]? = some s) :
    (review check_32153ea0e1b6_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32153ea0e1b6_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_32153ea0e1b6_13 e k s h, applicable check_32153ea0e1b6_13 e k s h⟩
example : probes check_32153ea0e1b6_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
