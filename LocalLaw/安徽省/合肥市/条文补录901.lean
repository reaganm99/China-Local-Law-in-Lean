import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十四条（节选）　学生对学生人身伤害事故负有责任的，学校可以给予相应的处分。
条件许可行为
-/
def check_44043b58d5e1_34 : Rule := ⟨.may, some "学生对学生人身伤害事故负有责任的", some "学校", "给予相应的处分"⟩
theorem rule_44043b58d5e1_34 (x : Request) :
    basis check_44043b58d5e1_34 x = .allowed ↔ established check_44043b58d5e1_34 x :=
  basis_iff check_44043b58d5e1_34 x
example : tests check_44043b58d5e1_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十六条（节选）　如果主任会议认为该法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_85032ca7f8cb_16 : Rule := ⟨.may, some "如果主任会议认为该法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_85032ca7f8cb_16 (x : Request) :
    basis check_85032ca7f8cb_16 x = .allowed ↔ established check_85032ca7f8cb_16 x :=
  basis_iff check_85032ca7f8cb_16 x
example : tests check_85032ca7f8cb_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十八条（节选）　有关专门委员会和工作机构进行立法调研时，可以邀请有关的市人民代表大会代表参加。
条件许可行为
-/
def check_85032ca7f8cb_18 : Rule := ⟨.may, some "有关专门委员会和工作机构进行立法调研时", none, "邀请有关的市人民代表大会代表参加"⟩
theorem rule_85032ca7f8cb_18 (x : Request) :
    basis check_85032ca7f8cb_18 x = .allowed ↔ established check_85032ca7f8cb_18 x :=
  basis_iff check_85032ca7f8cb_18 x
example : tests check_85032ca7f8cb_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十条（节选）　对法规案审议意见比较一致的，可以经一次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_85032ca7f8cb_20 : Rule := ⟨.may, some "对法规案审议意见比较一致的", none, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_85032ca7f8cb_20 (x : Request) :
    basis check_85032ca7f8cb_20 x = .allowed ↔ established check_85032ca7f8cb_20 x :=
  basis_iff check_85032ca7f8cb_20 x
example : tests check_85032ca7f8cb_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十八条（节选）　有关行政部门制定的涉及投资环境的规范性文件未按照规定公布的，投资者或者企业有权拒绝执行。
条件权利行使
-/
def check_ff2f8f34ec24_38 : Rule := ⟨.right, some "有关行政部门制定的涉及投资环境的规范性文件未按照规定公布的", some "投资者或者企业", "拒绝执行"⟩
theorem rule_ff2f8f34ec24_38 (x : Request) :
    basis check_ff2f8f34ec24_38 x = .entitled ↔ established check_ff2f8f34ec24_38 x :=
  basis_iff check_ff2f8f34ec24_38 x
example : tests check_ff2f8f34ec24_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十九条（节选）　投资者或者企业认为市、县（市）区人民政府有关行政部门发布的规范性文件侵害其合法权益的，可以向本级人民政府或者上一级人民政府行政主管部门提出审查建议；
条件许可行为
-/
def check_ff2f8f34ec24_39 : Rule := ⟨.may, some "投资者或者企业认为市、县（市）区人民政府有关行政部门发布的规范性文件侵害其合法权益的", none, "向本级人民政府或者上一级人民政府行政主管部门提出审查建议"⟩
theorem rule_ff2f8f34ec24_39 (x : Request) :
    basis check_ff2f8f34ec24_39 x = .allowed ↔ established check_ff2f8f34ec24_39 x :=
  basis_iff check_ff2f8f34ec24_39 x
example : tests check_ff2f8f34ec24_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十一条（节选）　业主逾期未交纳物业服务费的，业主委员会、物业服务企业可以催告其限期交纳；
条件许可行为
-/
def check_acefd529c497_31 : Rule := ⟨.may, some "业主逾期未交纳物业服务费的", some "业主委员会、物业服务企业", "催告其限期交纳"⟩
theorem rule_acefd529c497_31 (x : Request) :
    basis check_acefd529c497_31 x = .allowed ↔ established check_acefd529c497_31 x :=
  basis_iff check_acefd529c497_31 x
example : tests check_acefd529c497_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十九条（节选）　学校可以依法向使用体育场地设施的公众收取必要的费用。
主体许可行为
-/
def check_f42f52b7c44c_19 : Rule := ⟨.may, none, some "学校", "依法向使用体育场地设施的公众收取必要的费用"⟩
theorem rule_f42f52b7c44c_19 (x : Request) :
    basis check_f42f52b7c44c_19 x = .allowed ↔ established check_f42f52b7c44c_19 x :=
  basis_iff check_f42f52b7c44c_19 x
example : tests check_f42f52b7c44c_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第二十三条（节选）　公共资源交易竞争主体或者其他利害关系人认为交易文件、交易过程、交易结果侵害了自身合法权益的，可以依法以书面形式向公共资源交易项目单位提出异议。
条件许可行为
-/
def check_8d9ba4f5e1fb_23 : Rule := ⟨.may, some "公共资源交易竞争主体或者其他利害关系人认为交易文件、交易过程、交易结果侵害了自身合法权益的", none, "依法以书面形式向公共资源交易项目单位提出异议"⟩
theorem rule_8d9ba4f5e1fb_23 (x : Request) :
    basis check_8d9ba4f5e1fb_23 x = .allowed ↔ established check_8d9ba4f5e1fb_23 x :=
  basis_iff check_8d9ba4f5e1fb_23 x
example : tests check_8d9ba4f5e1fb_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十一条（节选）　公共资源交易竞争主体或者其他利害关系人对异议的答复不满意的，可以在法定时限内向公共资源交易行政主管部门或者有关部门投诉。
条件许可行为
-/
def check_8d9ba4f5e1fb_31 : Rule := ⟨.may, some "公共资源交易竞争主体或者其他利害关系人对异议的答复不满意的", none, "在法定时限内向公共资源交易行政主管部门或者有关部门投诉"⟩
theorem rule_8d9ba4f5e1fb_31 (x : Request) :
    basis check_8d9ba4f5e1fb_31 x = .allowed ↔ established check_8d9ba4f5e1fb_31 x :=
  basis_iff check_8d9ba4f5e1fb_31 x
example : tests check_8d9ba4f5e1fb_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十条（节选）　单位和个人发现走失犬只、无主犬只的，可以将其送至犬只收容场所。
条件许可行为
-/
def check_0ed234e1bec3_30 : Rule := ⟨.may, some "单位和个人发现走失犬只、无主犬只的", none, "将其送至犬只收容场所"⟩
theorem rule_0ed234e1bec3_30 (x : Request) :
    basis check_0ed234e1bec3_30 x = .allowed ↔ established check_0ed234e1bec3_30 x :=
  basis_iff check_0ed234e1bec3_30 x
example : tests check_0ed234e1bec3_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十条（节选）　任何单位和个人有权对餐饮浪费行为进行劝阻、投诉、举报；
主体权利行使
-/
def check_19c55b744c7d_10 : Rule := ⟨.right, none, some "任何单位和个人", "对餐饮浪费行为进行劝阻、投诉、举报"⟩
theorem rule_19c55b744c7d_10 (x : Request) :
    basis check_19c55b744c7d_10 x = .entitled ↔ established check_19c55b744c7d_10 x :=
  basis_iff check_19c55b744c7d_10 x
example : tests check_19c55b744c7d_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第五条（节选）　劳动者可以通过公共就业服务机构、职业中介机构介绍或者直接联系用人单位等渠道求职。
主体许可行为
-/
def check_6b6e6808be09_5 : Rule := ⟨.may, none, some "劳动者", "通过公共就业服务机构、职业中介机构介绍或者直接联系用人单位等渠道求职"⟩
theorem rule_6b6e6808be09_5 (x : Request) :
    basis check_6b6e6808be09_5 x = .allowed ↔ established check_6b6e6808be09_5 x :=
  basis_iff check_6b6e6808be09_5 x
example : tests check_6b6e6808be09_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十七条（节选）　地下综合管廊运营期间通过收费不能弥补建设、运营成本的，市、县（市）区人民政府可以根据实际情况给予补贴。
条件许可行为
-/
def check_b6de4ce093af_17 : Rule := ⟨.may, some "地下综合管廊运营期间通过收费不能弥补建设、运营成本的", some "市、县（市）区人民政府", "根据实际情况给予补贴"⟩
theorem rule_b6de4ce093af_17 (x : Request) :
    basis check_b6de4ce093af_17 x = .allowed ↔ established check_b6de4ce093af_17 x :=
  basis_iff check_b6de4ce093af_17 x
example : tests check_b6de4ce093af_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十三条（节选）　建设项目因安全、保密、环境保护、防震救灾、卫生、交通、资源分布等原因需要与其他建设项目保持一定距离的，可以独立选址。
条件许可行为
-/
def check_17f0adbb0342_23 : Rule := ⟨.may, some "建设项目因安全、保密、环境保护、防震救灾、卫生、交通、资源分布等原因需要与其他建设项目保持一定距离的", none, "独立选址"⟩
theorem rule_17f0adbb0342_23 (x : Request) :
    basis check_17f0adbb0342_23 x = .allowed ↔ established check_17f0adbb0342_23 x :=
  basis_iff check_17f0adbb0342_23 x
example : tests check_17f0adbb0342_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十三条（节选）　公民、法人或者其他组织有权向城乡规划主管部门或者其他有关部门举报违反城乡规划管理的行为；
主体权利行使
-/
def check_17f0adbb0342_53 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "向城乡规划主管部门或者其他有关部门举报违反城乡规划管理的行为"⟩
theorem rule_17f0adbb0342_53 (x : Request) :
    basis check_17f0adbb0342_53 x = .entitled ↔ established check_17f0adbb0342_53 x :=
  basis_iff check_17f0adbb0342_53 x
example : tests check_17f0adbb0342_53 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第八条（节选）　有关行政主管部门可以委托机场、车站等区域的管理机构履行相关城市管理职责。
主体许可行为
-/
def check_c30e87c6a164_8 : Rule := ⟨.may, none, some "有关行政主管部门", "委托机场、车站等区域的管理机构履行相关城市管理职责"⟩
theorem rule_c30e87c6a164_8 (x : Request) :
    basis check_c30e87c6a164_8 x = .allowed ↔ established check_c30e87c6a164_8 x :=
  basis_iff check_c30e87c6a164_8 x
example : tests check_c30e87c6a164_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五十二条（节选）　对不履行行政决定的，作出行政决定的部门可以通知有关行政主管部门在办理相关行政许可时督促当事人履行义务。
条件许可行为
-/
def check_c30e87c6a164_52 : Rule := ⟨.may, some "对不履行行政决定的", some "作出行政决定的部门", "通知有关行政主管部门在办理相关行政许可时督促当事人履行义务"⟩
theorem rule_c30e87c6a164_52 (x : Request) :
    basis check_c30e87c6a164_52 x = .allowed ↔ established check_c30e87c6a164_52 x :=
  basis_iff check_c30e87c6a164_52 x
example : tests check_c30e87c6a164_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第五条（节选）　投资、捐资、认建、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_b01603cd0151_5 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_b01603cd0151_5 (x : Request) :
    basis check_b01603cd0151_5 x = .allowed ↔ established check_b01603cd0151_5 x :=
  basis_iff check_b01603cd0151_5 x
example : tests check_b01603cd0151_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第六条（节选）　任何单位和个人有权对违法处理建筑垃圾行为进行投诉、举报。
主体权利行使
-/
def check_5a8f058c4f93_6 : Rule := ⟨.right, none, some "任何单位和个人", "对违法处理建筑垃圾行为进行投诉、举报"⟩
theorem rule_5a8f058c4f93_6 (x : Request) :
    basis check_5a8f058c4f93_6 x = .entitled ↔ established check_5a8f058c4f93_6 x :=
  basis_iff check_5a8f058c4f93_6 x
example : tests check_5a8f058c4f93_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_0ae5cfdd4786_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_0ae5cfdd4786_23 (x : Request) :
    basis check_0ae5cfdd4786_23 x = .allowed ↔ established check_0ae5cfdd4786_23 x :=
  basis_iff check_0ae5cfdd4786_23 x
example : tests check_0ae5cfdd4786_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或提起行政诉讼。
条件许可行为
-/
def check_5f508ca6ec35_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或提起行政诉讼"⟩
theorem rule_5f508ca6ec35_30 (x : Request) :
    basis check_5f508ca6ec35_30 x = .allowed ↔ established check_5f508ca6ec35_30 x :=
  basis_iff check_5f508ca6ec35_30 x
example : tests check_5f508ca6ec35_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第七条（节选）　任何单位和个人有权对破坏河道及其设施、损害或者污染河道生态环境的行为进行投诉、举报。
主体权利行使
-/
def check_537a7c9d3a5a_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏河道及其设施、损害或者污染河道生态环境的行为进行投诉、举报"⟩
theorem rule_537a7c9d3a5a_7 (x : Request) :
    basis check_537a7c9d3a5a_7 x = .entitled ↔ established check_537a7c9d3a5a_7 x :=
  basis_iff check_537a7c9d3a5a_7 x
example : tests check_537a7c9d3a5a_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十条（节选）　机关、团体、企业、事业等单位以及居民委员会、村民委员会可以根据需要建立志愿消防队等消防组织。
主体许可行为
-/
def check_d236f17a97c9_40 : Rule := ⟨.may, none, some "机关、团体、企业、事业等单位以及居民委员会、村民委员会", "根据需要建立志愿消防队等消防组织"⟩
theorem rule_d236f17a97c9_40 (x : Request) :
    basis check_d236f17a97c9_40 x = .allowed ↔ established check_d236f17a97c9_40 x :=
  basis_iff check_d236f17a97c9_40 x
example : tests check_d236f17a97c9_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第十五条（节选）　符合免交临床用血费用条件的，可以在就诊医疗机构核销临床用血费用；
条件许可行为
-/
def check_4563cd8632d4_15 : Rule := ⟨.may, some "符合免交临床用血费用条件的", none, "在就诊医疗机构核销临床用血费用"⟩
theorem rule_4563cd8632d4_15 (x : Request) :
    basis check_4563cd8632d4_15 x = .allowed ↔ established check_4563cd8632d4_15 x :=
  basis_iff check_4563cd8632d4_15 x
example : tests check_4563cd8632d4_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十八条（节选）　生活垃圾投放不符合分类规定的，管理责任人可以要求投放人按照规定进行分拣后再行投放；
条件许可行为
-/
def check_e29b95f24a95_28 : Rule := ⟨.may, some "生活垃圾投放不符合分类规定的", some "管理责任人", "要求投放人按照规定进行分拣后再行投放"⟩
theorem rule_e29b95f24a95_28 (x : Request) :
    basis check_e29b95f24a95_28 x = .allowed ↔ established check_e29b95f24a95_28 x :=
  basis_iff check_e29b95f24a95_28 x
example : tests check_e29b95f24a95_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第七条（节选）　任何单位或者个人有权检举、揭发统计违法行为。
主体权利行使
-/
def check_5a98621ecafb_7 : Rule := ⟨.right, none, some "任何单位或者个人", "检举、揭发统计违法行为"⟩
theorem rule_5a98621ecafb_7 (x : Request) :
    basis check_5a98621ecafb_7 x = .entitled ↔ established check_5a98621ecafb_7 x :=
  basis_iff check_5a98621ecafb_7 x
example : tests check_5a98621ecafb_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十一条（节选）　公民、法人或者其它组织需要了解本市有关统计资料的，可以向统计行政主管部门查询或者委托调查。
条件许可行为
-/
def check_5a98621ecafb_21 : Rule := ⟨.may, some "公民、法人或者其它组织需要了解本市有关统计资料的", none, "向统计行政主管部门查询或者委托调查"⟩
theorem rule_5a98621ecafb_21 (x : Request) :
    basis check_5a98621ecafb_21 x = .allowed ↔ established check_5a98621ecafb_21 x :=
  basis_iff check_5a98621ecafb_21 x
example : tests check_5a98621ecafb_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十四条（节选）　条件具备的，可以结合太阳能、浅层地热能、生物质能、空气能等可再生能源以及余热、废热进行综合利用。
条件许可行为
-/
def check_70211215ceab_44 : Rule := ⟨.may, some "条件具备的", none, "结合太阳能、浅层地热能、生物质能、空气能等可再生能源以及余热、废热进行综合利用"⟩
theorem rule_70211215ceab_44 (x : Request) :
    basis check_70211215ceab_44 x = .allowed ↔ established check_70211215ceab_44 x :=
  basis_iff check_70211215ceab_44 x
example : tests check_70211215ceab_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十二条（节选）　低速载货汽车、三轮汽车、拖拉机、变型拖拉机违反道路交通安全管理规定以及非机动车驾驶人拒绝接受罚款处罚的，公安机关交通管理部门可以扣留车辆。
条件许可行为
-/
def check_c8b59d605363_62 : Rule := ⟨.may, some "低速载货汽车、三轮汽车、拖拉机、变型拖拉机违反道路交通安全管理规定以及非机动车驾驶人拒绝接受罚款处罚的", some "公安机关交通管理部门", "扣留车辆"⟩
theorem rule_c8b59d605363_62 (x : Request) :
    basis check_c8b59d605363_62 x = .allowed ↔ established check_c8b59d605363_62 x :=
  basis_iff check_c8b59d605363_62 x
example : tests check_c8b59d605363_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
