import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十八条（节选）　在承德避暑山庄及周围寺庙的保护范围和建设控制地带内，不得建设污染环境的生产设施；
直接禁止行为
-/
def check_110a8015eabd_18 : Rule := ⟨.direct, "在承德避暑山庄及周围寺庙的保护范围和建设控制地带内，", "", "建设污染环境的生产设施"⟩
theorem rule_110a8015eabd_18 (e : Evidence) :
    review check_110a8015eabd_18 e = .conflict ↔ conflictFacts check_110a8015eabd_18 e :=
  conflict_iff check_110a8015eabd_18 e
example : tests check_110a8015eabd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五十九条（节选）　任何单位和个人不得强制或者变相强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品或者接受指定服务；
直接禁止行为
-/
def check_8d41e432a84e_59 : Rule := ⟨.direct, "任何单位和个人", "", "强制或者变相强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品或者接受指定服务"⟩
theorem rule_8d41e432a84e_59 (e : Evidence) :
    review check_8d41e432a84e_59 e = .conflict ↔ conflictFacts check_8d41e432a84e_59 e :=
  conflict_iff check_8d41e432a84e_59 e
example : tests check_8d41e432a84e_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第十条（节选）　禁止违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的乡村地区转移、倾倒、填埋或者跨行政区域倾倒、填埋。
直接禁止行为
-/
def check_7b6cd4d00a7e_10 : Rule := ⟨.direct, "", "", "违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的乡村地区转移、倾倒、填埋或者跨行政区域倾倒、填埋"⟩
theorem rule_7b6cd4d00a7e_10 (e : Evidence) :
    review check_7b6cd4d00a7e_10 e = .conflict ↔ conflictFacts check_7b6cd4d00a7e_10 e :=
  conflict_iff check_7b6cd4d00a7e_10 e
example : tests check_7b6cd4d00a7e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十二条（节选）　主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_adb475454362_22 : Rule := ⟨.direct, "主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_adb475454362_22 (e : Evidence) :
    review check_adb475454362_22 e = .conflict ↔ conflictFacts check_adb475454362_22 e :=
  conflict_iff check_adb475454362_22 e
example : tests check_adb475454362_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十三条（节选）　常务委员会的组成人员不得担任国家行政机关、监察机关、审判机关和检察机关职务；
直接禁止行为
-/
def check_ed6cacded8fd_13 : Rule := ⟨.direct, "常务委员会的组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关职务"⟩
theorem rule_ed6cacded8fd_13 (e : Evidence) :
    review check_ed6cacded8fd_13 e = .conflict ↔ conflictFacts check_ed6cacded8fd_13 e :=
  conflict_iff check_ed6cacded8fd_13 e
example : tests check_ed6cacded8fd_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第十四条（节选）　严禁以会议、培训等名义组织宴请或者大吃大喝。
直接禁止行为
-/
def check_18b160e79133_14 : Rule := ⟨.direct, "", "", "以会议、培训等名义组织宴请或者大吃大喝"⟩
theorem rule_18b160e79133_14 (e : Evidence) :
    review check_18b160e79133_14 e = .conflict ↔ conflictFacts check_18b160e79133_14 e :=
  conflict_iff check_18b160e79133_14 e
example : tests check_18b160e79133_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第二十四条（节选）　职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意不得撤销或者变更。
直接禁止行为
-/
def check_0137303619b7_24 : Rule := ⟨.direct, "职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意", "", "撤销或者变更"⟩
theorem rule_0137303619b7_24 (e : Evidence) :
    review check_0137303619b7_24 e = .conflict ↔ conflictFacts check_0137303619b7_24 e :=
  conflict_iff check_0137303619b7_24 e
example : tests check_0137303619b7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十一条（节选）　公司制企业高级管理人员和财务、人力资源部门负责人不得担任职工董事、职工监事。
直接禁止行为
-/
def check_0137303619b7_31 : Rule := ⟨.direct, "公司制企业高级管理人员和财务、人力资源部门负责人", "", "担任职工董事、职工监事"⟩
theorem rule_0137303619b7_31 (e : Evidence) :
    review check_0137303619b7_31 e = .conflict ↔ conflictFacts check_0137303619b7_31 e :=
  conflict_iff check_0137303619b7_31 e
example : tests check_0137303619b7_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十条（节选）　本省严格控制新设行政许可，严禁在法定行政许可之外以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_cf896130120c_10 : Rule := ⟨.direct, "本省严格控制新设行政许可，", "", "在法定行政许可之外以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_cf896130120c_10 (e : Evidence) :
    review check_cf896130120c_10 e = .conflict ↔ conflictFacts check_cf896130120c_10 e :=
  conflict_iff check_cf896130120c_10 e
example : tests check_cf896130120c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十条（节选）　供热企业不得伪造、变造、买卖、出租、出借经营许可证。
直接禁止行为
-/
def check_cd7fc4f3f073_10 : Rule := ⟨.direct, "供热企业", "", "伪造、变造、买卖、出租、出借经营许可证"⟩
theorem rule_cd7fc4f3f073_10 (e : Evidence) :
    review check_cd7fc4f3f073_10 e = .conflict ↔ conflictFacts check_cd7fc4f3f073_10 e :=
  conflict_iff check_cd7fc4f3f073_10 e
example : tests check_cd7fc4f3f073_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十一条（节选）　设区的市建成区内的建设项目，禁止在施工现场搅拌混凝土和砂浆；
直接禁止行为
-/
def check_9a942f8bab6c_21 : Rule := ⟨.direct, "设区的市建成区内的建设项目，", "", "在施工现场搅拌混凝土和砂浆"⟩
theorem rule_9a942f8bab6c_21 (e : Evidence) :
    review check_9a942f8bab6c_21 e = .conflict ↔ conflictFacts check_9a942f8bab6c_21 e :=
  conflict_iff check_9a942f8bab6c_21 e
example : tests check_9a942f8bab6c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十五条（节选）　该单位及其工作人员不得阻碍或者拒绝提供相关技术资料。
直接禁止行为
-/
def check_71bf86719977_25 : Rule := ⟨.direct, "该单位及其工作人员", "", "阻碍或者拒绝提供相关技术资料"⟩
theorem rule_71bf86719977_25 (e : Evidence) :
    review check_71bf86719977_25 e = .conflict ↔ conflictFacts check_71bf86719977_25 e :=
  conflict_iff check_71bf86719977_25 e
example : tests check_71bf86719977_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十六条（节选）　公安机关各警种、单位和基层所队不得自行组织实施辅警招聘工作。
直接禁止行为
-/
def check_b4cb86695b0f_16 : Rule := ⟨.direct, "公安机关各警种、单位和基层所队", "", "自行组织实施辅警招聘工作"⟩
theorem rule_b4cb86695b0f_16 (e : Evidence) :
    review check_b4cb86695b0f_16 e = .conflict ↔ conflictFacts check_b4cb86695b0f_16 e :=
  conflict_iff check_b4cb86695b0f_16 e
example : tests check_b4cb86695b0f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第八条（节选）　公益性质的农业机械试验示范基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人不得侵占和挪用。
直接禁止行为
-/
def check_f7dd40b06231_8 : Rule := ⟨.direct, "公益性质的农业机械试验示范基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人", "", "侵占和挪用"⟩
theorem rule_f7dd40b06231_8 (e : Evidence) :
    review check_f7dd40b06231_8 e = .conflict ↔ conflictFacts check_f7dd40b06231_8 e :=
  conflict_iff check_f7dd40b06231_8 e
example : tests check_f7dd40b06231_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十五条（节选）　禁止改装、拆除农业机械安全设施。
直接禁止行为
-/
def check_f7dd40b06231_35 : Rule := ⟨.direct, "", "", "改装、拆除农业机械安全设施"⟩
theorem rule_f7dd40b06231_35 (e : Evidence) :
    review check_f7dd40b06231_35 e = .conflict ↔ conflictFacts check_f7dd40b06231_35 e :=
  conflict_iff check_f7dd40b06231_35 e
example : tests check_f7dd40b06231_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十条（节选）　土地承包期内，发包方不得违反法律、行政法规规定收回和调整承包地。
直接禁止行为
-/
def check_178af47c225c_30 : Rule := ⟨.direct, "土地承包期内，发包方", "", "违反法律、行政法规规定收回和调整承包地"⟩
theorem rule_178af47c225c_30 (e : Evidence) :
    review check_178af47c225c_30 e = .conflict ↔ conflictFacts check_178af47c225c_30 e :=
  conflict_iff check_178af47c225c_30 e
example : tests check_178af47c225c_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十二条（节选）　不得因参加医疗责任保险提高现有医疗收费标准或者变相增加患者负担。
直接禁止行为
-/
def check_fe38963de0b1_52 : Rule := ⟨.direct, "", "", "因参加医疗责任保险提高现有医疗收费标准或者变相增加患者负担"⟩
theorem rule_fe38963de0b1_52 (e : Evidence) :
    review check_fe38963de0b1_52 e = .conflict ↔ conflictFacts check_fe38963de0b1_52 e :=
  conflict_iff check_fe38963de0b1_52 e
example : tests check_fe38963de0b1_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十九条（节选）　对于选民和各政党、各人民团体提出的代表候选人和各候选人的情况由选区上报选举委员会，任何组织和个人不得调换和增减。
直接禁止行为
-/
def check_8cc259167bfe_29 : Rule := ⟨.direct, "对于选民和各政党、各人民团体提出的代表候选人和各候选人的情况由选区上报选举委员会，任何组织和个人", "", "调换和增减"⟩
theorem rule_8cc259167bfe_29 (e : Evidence) :
    review check_8cc259167bfe_29 e = .conflict ↔ conflictFacts check_8cc259167bfe_29 e :=
  conflict_iff check_8cc259167bfe_29 e
example : tests check_8cc259167bfe_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十三条（节选）　公民参加县乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_8cc259167bfe_33 : Rule := ⟨.direct, "公民参加县乡两级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_8cc259167bfe_33 (e : Evidence) :
    review check_8cc259167bfe_33 e = .conflict ↔ conflictFacts check_8cc259167bfe_33 e :=
  conflict_iff check_8cc259167bfe_33 e
example : tests check_8cc259167bfe_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第八条（节选）　经营者不得擅自生产、销售与知名商品相同或者近似的特有的包装、装潢以及含有特有名称的包装、装潢。
擅自行为限制
-/
def check_6cd6b81ec9d7_8 : Rule := ⟨.unilateral, "经营者", "擅自", "生产、销售与知名商品相同或者近似的特有的包装、装潢以及含有特有名称的包装、装潢"⟩
theorem rule_6cd6b81ec9d7_8 (e : Evidence) :
    review check_6cd6b81ec9d7_8 e = .conflict ↔ conflictFacts check_6cd6b81ec9d7_8 e :=
  conflict_iff check_6cd6b81ec9d7_8 e
example : tests check_6cd6b81ec9d7_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十四条（节选）　经营者不得用给付财物或者其他利益的手段进行贿赂以销售、购买商品或者提供、接受服务。
直接禁止行为
-/
def check_6cd6b81ec9d7_14 : Rule := ⟨.direct, "经营者", "", "用给付财物或者其他利益的手段进行贿赂以销售、购买商品或者提供、接受服务"⟩
theorem rule_6cd6b81ec9d7_14 (e : Evidence) :
    review check_6cd6b81ec9d7_14 e = .conflict ↔ conflictFacts check_6cd6b81ec9d7_14 e :=
  conflict_iff check_6cd6b81ec9d7_14 e
example : tests check_6cd6b81ec9d7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十七条（节选）　经营者未经授权不得以特约经销、指定经销、总代理、特约修理或者其他类似名义从事欺骗性经营活动；
须事先办理手续
-/
def check_6cd6b81ec9d7_17 : Rule := ⟨.prior .procedure, "经营者未经授权", "未经授权", "以特约经销、指定经销、总代理、特约修理或者其他类似名义从事欺骗性经营活动"⟩
theorem rule_6cd6b81ec9d7_17 (e : Evidence) :
    review check_6cd6b81ec9d7_17 e = .conflict ↔ conflictFacts check_6cd6b81ec9d7_17 e :=
  conflict_iff check_6cd6b81ec9d7_17 e
example : tests check_6cd6b81ec9d7_17 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十一条（节选）　经营者销售商品或者提供服务，不得违背购买者的意愿搭售商品、提供服务或者对商品的价格、销售地区和经营对象等进行不合理的限制。
直接禁止行为
-/
def check_6cd6b81ec9d7_21 : Rule := ⟨.direct, "经营者销售商品或者提供服务，", "", "违背购买者的意愿搭售商品、提供服务或者对商品的价格、销售地区和经营对象等进行不合理的限制"⟩
theorem rule_6cd6b81ec9d7_21 (e : Evidence) :
    review check_6cd6b81ec9d7_21 e = .conflict ↔ conflictFacts check_6cd6b81ec9d7_21 e :=
  conflict_iff check_6cd6b81ec9d7_21 e
example : tests check_6cd6b81ec9d7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十三条（节选）　罚没收入一律上缴国库，任何部门、个人不得截留、私分。
直接禁止行为
-/
def check_6cd6b81ec9d7_53 : Rule := ⟨.direct, "罚没收入一律上缴国库，任何部门、个人", "", "截留、私分"⟩
theorem rule_6cd6b81ec9d7_53 (e : Evidence) :
    review check_6cd6b81ec9d7_53 e = .conflict ↔ conflictFacts check_6cd6b81ec9d7_53 e :=
  conflict_iff check_6cd6b81ec9d7_53 e
example : tests check_6cd6b81ec9d7_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三条（节选）　禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_5afa12e380ba_3 : Rule := ⟨.direct, "", "", "任何形式的家庭暴力"⟩
theorem rule_5afa12e380ba_3 (e : Evidence) :
    review check_5afa12e380ba_3 e = .conflict ↔ conflictFacts check_5afa12e380ba_3 e :=
  conflict_iff check_5afa12e380ba_3 e
example : tests check_5afa12e380ba_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十九条（节选）　禁止违反国家强制性标准对产品进行过度包装。
直接禁止行为
-/
def check_7403c2f65118_29 : Rule := ⟨.direct, "", "", "违反国家强制性标准对产品进行过度包装"⟩
theorem rule_7403c2f65118_29 (e : Evidence) :
    review check_7403c2f65118_29 e = .conflict ↔ conflictFacts check_7403c2f65118_29 e :=
  conflict_iff check_7403c2f65118_29 e
example : tests check_7403c2f65118_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十七条（节选）　禁止任何单位或者个人向河流、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物。
直接禁止行为
-/
def check_9283ed4b6456_17 : Rule := ⟨.direct, "", "", "任何单位或者个人向河流、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物"⟩
theorem rule_9283ed4b6456_17 (e : Evidence) :
    review check_9283ed4b6456_17 e = .conflict ↔ conflictFacts check_9283ed4b6456_17 e :=
  conflict_iff check_9283ed4b6456_17 e
example : tests check_9283ed4b6456_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十二条（节选）　禁止任何单位和个人接收非法转移的危险废物。
直接禁止行为
-/
def check_9283ed4b6456_52 : Rule := ⟨.direct, "", "", "任何单位和个人接收非法转移的危险废物"⟩
theorem rule_9283ed4b6456_52 (e : Evidence) :
    review check_9283ed4b6456_52 e = .conflict ↔ conflictFacts check_9283ed4b6456_52 e :=
  conflict_iff check_9283ed4b6456_52 e
example : tests check_9283ed4b6456_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十八条（节选）　禁止在居民住宅区和学校、医院、疗养院、养老院等单位周边新建、改建、扩建可能造成土壤污染的建设项目。
直接禁止行为
-/
def check_81c1a6dd6b79_18 : Rule := ⟨.direct, "", "", "在居民住宅区和学校、医院、疗养院、养老院等单位周边新建、改建、扩建可能造成土壤污染的建设项目"⟩
theorem rule_81c1a6dd6b79_18 (e : Evidence) :
    review check_81c1a6dd6b79_18 e = .conflict ↔ conflictFacts check_81c1a6dd6b79_18 e :=
  conflict_iff check_81c1a6dd6b79_18 e
example : tests check_81c1a6dd6b79_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十二条（节选）　禁止将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦。
直接禁止行为
-/
def check_81c1a6dd6b79_32 : Rule := ⟨.direct, "", "", "将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦"⟩
theorem rule_81c1a6dd6b79_32 (e : Evidence) :
    review check_81c1a6dd6b79_32 e = .conflict ↔ conflictFacts check_81c1a6dd6b79_32 e :=
  conflict_iff check_81c1a6dd6b79_32 e
example : tests check_81c1a6dd6b79_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十七条（节选）　实施风险管控、修复活动，不得对土壤和周边环境造成新的污染。
直接禁止行为
-/
def check_81c1a6dd6b79_37 : Rule := ⟨.direct, "实施风险管控、修复活动，", "", "对土壤和周边环境造成新的污染"⟩
theorem rule_81c1a6dd6b79_37 (e : Evidence) :
    review check_81c1a6dd6b79_37 e = .conflict ↔ conflictFacts check_81c1a6dd6b79_37 e :=
  conflict_iff check_81c1a6dd6b79_37 e
example : tests check_81c1a6dd6b79_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十四条（节选）　禁止将深层地下水作为地下水源热泵系统的水源。
直接禁止行为
-/
def check_128de23a49b2_24 : Rule := ⟨.direct, "", "", "将深层地下水作为地下水源热泵系统的水源"⟩
theorem rule_128de23a49b2_24 (e : Evidence) :
    review check_128de23a49b2_24 e = .conflict ↔ conflictFacts check_128de23a49b2_24 e :=
  conflict_iff check_128de23a49b2_24 e
example : tests check_128de23a49b2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十二条（节选）　有固定门店的餐饮服务经营者不得主动向消费者提供一次性餐具。
直接禁止行为
-/
def check_8b9a2175b1ed_22 : Rule := ⟨.direct, "有固定门店的餐饮服务经营者", "", "主动向消费者提供一次性餐具"⟩
theorem rule_8b9a2175b1ed_22 (e : Evidence) :
    review check_8b9a2175b1ed_22 e = .conflict ↔ conflictFacts check_8b9a2175b1ed_22 e :=
  conflict_iff check_8b9a2175b1ed_22 e
example : tests check_8b9a2175b1ed_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十条（节选）　不得随意倾倒、丢弃、抛撒、遗撒、焚烧或者堆放生活垃圾。
直接禁止行为
-/
def check_8b9a2175b1ed_30 : Rule := ⟨.direct, "", "", "随意倾倒、丢弃、抛撒、遗撒、焚烧或者堆放生活垃圾"⟩
theorem rule_8b9a2175b1ed_30 (e : Evidence) :
    review check_8b9a2175b1ed_30 e = .conflict ↔ conflictFacts check_8b9a2175b1ed_30 e :=
  conflict_iff check_8b9a2175b1ed_30 e
example : tests check_8b9a2175b1ed_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十五条（节选）　建设工程勘察、设计等单位不得违反规划条件或者规划许可开展建设工程相关业务。
直接禁止行为
-/
def check_0713ee63705a_35 : Rule := ⟨.direct, "建设工程勘察、设计等单位", "", "违反规划条件或者规划许可开展建设工程相关业务"⟩
theorem rule_0713ee63705a_35 (e : Evidence) :
    review check_0713ee63705a_35 e = .conflict ↔ conflictFacts check_0713ee63705a_35 e :=
  conflict_iff check_0713ee63705a_35 e
example : tests check_0713ee63705a_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十九条（节选）　对不符合城乡规划的建设项目，不得核发规划许可证件。
直接禁止行为
-/
def check_0713ee63705a_39 : Rule := ⟨.direct, "对不符合城乡规划的建设项目，", "", "核发规划许可证件"⟩
theorem rule_0713ee63705a_39 (e : Evidence) :
    review check_0713ee63705a_39 e = .conflict ↔ conflictFacts check_0713ee63705a_39 e :=
  conflict_iff check_0713ee63705a_39 e
example : tests check_0713ee63705a_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第十六条（节选）　禁止无排污许可证或者不按照排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_72943cdb3206_16 : Rule := ⟨.direct, "", "", "无排污许可证或者不按照排污许可证的规定排放大气污染物"⟩
theorem rule_72943cdb3206_16 (e : Evidence) :
    review check_72943cdb3206_16 e = .conflict ↔ conflictFacts check_72943cdb3206_16 e :=
  conflict_iff check_72943cdb3206_16 e
example : tests check_72943cdb3206_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十一条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_72943cdb3206_51 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_72943cdb3206_51 (e : Evidence) :
    review check_72943cdb3206_51 e = .conflict ↔ conflictFacts check_72943cdb3206_51 e :=
  conflict_iff check_72943cdb3206_51 e
example : tests check_72943cdb3206_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十三条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定不得剥夺或者侵害妇女的合法权益。
直接禁止行为
-/
def check_efb3addc320f_23 : Rule := ⟨.direct, "村民自治章程、村规民约以及村民会议或者村民代表会议的决定", "", "剥夺或者侵害妇女的合法权益"⟩
theorem rule_efb3addc320f_23 (e : Evidence) :
    review check_efb3addc320f_23 e = .conflict ↔ conflictFacts check_efb3addc320f_23 e :=
  conflict_iff check_efb3addc320f_23 e
example : tests check_efb3addc320f_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十八条（节选）　中小学校周围二百米范围内不得设置营业性歌舞娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所。
直接禁止行为
-/
def check_e731cc5329d4_48 : Rule := ⟨.direct, "中小学校周围二百米范围内", "", "设置营业性歌舞娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所"⟩
theorem rule_e731cc5329d4_48 (e : Evidence) :
    review check_e731cc5329d4_48 e = .conflict ↔ conflictFacts check_e731cc5329d4_48 e :=
  conflict_iff check_e731cc5329d4_48 e
example : tests check_e731cc5329d4_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第五十五条（节选）　生产经营单位不得以任何形式与从业人员订立减轻或者免除其对从业人员因生产安全事故伤亡依法应承担责任的协议。
直接禁止行为
-/
def check_16c5d607e5bb_55 : Rule := ⟨.direct, "生产经营单位", "", "以任何形式与从业人员订立减轻或者免除其对从业人员因生产安全事故伤亡依法应承担责任的协议"⟩
theorem rule_16c5d607e5bb_55 (e : Evidence) :
    review check_16c5d607e5bb_55 e = .conflict ↔ conflictFacts check_16c5d607e5bb_55 e :=
  conflict_iff check_16c5d607e5bb_55 e
example : tests check_16c5d607e5bb_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第八条（节选）　宗教团体法定代表人不得兼任其他社会团体包括宗教团体的法定代表人。
直接禁止行为
-/
def check_111af4b3a8ea_8 : Rule := ⟨.direct, "宗教团体法定代表人", "", "兼任其他社会团体包括宗教团体的法定代表人"⟩
theorem rule_111af4b3a8ea_8 (e : Evidence) :
    review check_111af4b3a8ea_8 e = .conflict ↔ conflictFacts check_111af4b3a8ea_8 e :=
  conflict_iff check_111af4b3a8ea_8 e
example : tests check_111af4b3a8ea_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十九条（节选）　宗教活动场所由宗教团体申请设立，宗教团体以外的任何组织或者个人不得设立宗教活动场所。
直接禁止行为
-/
def check_111af4b3a8ea_19 : Rule := ⟨.direct, "宗教活动场所由宗教团体申请设立，宗教团体以外的任何组织或者个人", "", "设立宗教活动场所"⟩
theorem rule_111af4b3a8ea_19 (e : Evidence) :
    review check_111af4b3a8ea_19 e = .conflict ↔ conflictFacts check_111af4b3a8ea_19 e :=
  conflict_iff check_111af4b3a8ea_19 e
example : tests check_111af4b3a8ea_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十二条（节选）　禁止在宗教团体、宗教院校、宗教活动场所以外的公共场所设置宗教标识。
直接禁止行为
-/
def check_111af4b3a8ea_32 : Rule := ⟨.direct, "", "", "在宗教团体、宗教院校、宗教活动场所以外的公共场所设置宗教标识"⟩
theorem rule_111af4b3a8ea_32 (e : Evidence) :
    review check_111af4b3a8ea_32 e = .conflict ↔ conflictFacts check_111af4b3a8ea_32 e :=
  conflict_iff check_111af4b3a8ea_32 e
example : tests check_111af4b3a8ea_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十三条（节选）　禁止在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_111af4b3a8ea_43 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_111af4b3a8ea_43 (e : Evidence) :
    review check_111af4b3a8ea_43 e = .conflict ↔ conflictFacts check_111af4b3a8ea_43 e :=
  conflict_iff check_111af4b3a8ea_43 e
example : tests check_111af4b3a8ea_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十六条（节选）　禁止在宗教团体、宗教院校、宗教活动场所以外的公共场所散发宗教宣传品；
直接禁止行为
-/
def check_111af4b3a8ea_46 : Rule := ⟨.direct, "", "", "在宗教团体、宗教院校、宗教活动场所以外的公共场所散发宗教宣传品"⟩
theorem rule_111af4b3a8ea_46 (e : Evidence) :
    review check_111af4b3a8ea_46 e = .conflict ↔ conflictFacts check_111af4b3a8ea_46 e :=
  conflict_iff check_111af4b3a8ea_46 e
example : tests check_111af4b3a8ea_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十二条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房不得转让、抵押或者作为实物投资。
直接禁止行为
-/
def check_111af4b3a8ea_52 : Rule := ⟨.direct, "宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房", "", "转让、抵押或者作为实物投资"⟩
theorem rule_111af4b3a8ea_52 (e : Evidence) :
    review check_111af4b3a8ea_52 e = .conflict ↔ conflictFacts check_111af4b3a8ea_52 e :=
  conflict_iff check_111af4b3a8ea_52 e
example : tests check_111af4b3a8ea_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十四条（节选）　严禁侵占、私分或者违规转移、出售国有集体财产和宗教财产。
直接禁止行为
-/
def check_111af4b3a8ea_54 : Rule := ⟨.direct, "", "", "侵占、私分或者违规转移、出售国有集体财产和宗教财产"⟩
theorem rule_111af4b3a8ea_54 (e : Evidence) :
    review check_111af4b3a8ea_54 e = .conflict ↔ conflictFacts check_111af4b3a8ea_54 e :=
  conflict_iff check_111af4b3a8ea_54 e
example : tests check_111af4b3a8ea_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二十八条（节选）　禁止以任何名义改变、变相改变公办学校的性质。
直接禁止行为
-/
def check_f9114d1f9da8_28 : Rule := ⟨.direct, "", "", "以任何名义改变、变相改变公办学校的性质"⟩
theorem rule_f9114d1f9da8_28 (e : Evidence) :
    review check_f9114d1f9da8_28 e = .conflict ↔ conflictFacts check_f9114d1f9da8_28 e :=
  conflict_iff check_f9114d1f9da8_28 e
example : tests check_f9114d1f9da8_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十三条（节选）　居民会议的决议、决定和居民公约，不得与宪法、法律、法规、规章和国家的政策相抵触。
直接禁止行为
-/
def check_a2f8cfbacd3c_13 : Rule := ⟨.direct, "居民会议的决议、决定和居民公约，", "", "与宪法、法律、法规、规章和国家的政策相抵触"⟩
theorem rule_a2f8cfbacd3c_13 (e : Evidence) :
    review check_a2f8cfbacd3c_13 e = .conflict ↔ conflictFacts check_a2f8cfbacd3c_13 e :=
  conflict_iff check_a2f8cfbacd3c_13 e
example : tests check_a2f8cfbacd3c_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十七条（节选）　居民委员会的财产由居民委员会管理，任何部门和单位不得在任意平调或者上收。
直接禁止行为
-/
def check_a2f8cfbacd3c_17 : Rule := ⟨.direct, "居民委员会的财产由居民委员会管理，任何部门和单位", "", "在任意平调或者上收"⟩
theorem rule_a2f8cfbacd3c_17 (e : Evidence) :
    review check_a2f8cfbacd3c_17 e = .conflict ↔ conflictFacts check_a2f8cfbacd3c_17 e :=
  conflict_iff check_a2f8cfbacd3c_17 e
example : tests check_a2f8cfbacd3c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第十九条（节选）　任何部门不得对进城就业的农村劳动者设置歧视性登记项目和职业（工种）限制。
直接禁止行为
-/
def check_72cbf271705b_19 : Rule := ⟨.direct, "任何部门", "", "对进城就业的农村劳动者设置歧视性登记项目和职业（工种）限制"⟩
theorem rule_72cbf271705b_19 (e : Evidence) :
    review check_72cbf271705b_19 e = .conflict ↔ conflictFacts check_72cbf271705b_19 e :=
  conflict_iff check_72cbf271705b_19 e
example : tests check_72cbf271705b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十条（节选）　其所在单位和有关部门不得因其正常出境探亲而损害其正当权益。
直接禁止行为
-/
def check_5f2a07c0d2c5_20 : Rule := ⟨.direct, "其所在单位和有关部门", "", "因其正常出境探亲而损害其正当权益"⟩
theorem rule_5f2a07c0d2c5_20 (e : Evidence) :
    review check_5f2a07c0d2c5_20 e = .conflict ↔ conflictFacts check_5f2a07c0d2c5_20 e :=
  conflict_iff check_5f2a07c0d2c5_20 e
example : tests check_5f2a07c0d2c5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十三条（节选）　学校和其他教育机构以外的单位和个人，不得招用享受专业奖学金或者助学金的师范专业毕业生。
直接禁止行为
-/
def check_63b1c111e238_13 : Rule := ⟨.direct, "学校和其他教育机构以外的单位和个人，", "", "招用享受专业奖学金或者助学金的师范专业毕业生"⟩
theorem rule_63b1c111e238_13 (e : Evidence) :
    review check_63b1c111e238_13 e = .conflict ↔ conflictFacts check_63b1c111e238_13 e :=
  conflict_iff check_63b1c111e238_13 e
example : tests check_63b1c111e238_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第九条（节选）　捐赠的款物专门用于文物保护，任何单位或者个人不得侵占、挪用。
直接禁止行为
-/
def check_b2b559d2d279_9 : Rule := ⟨.direct, "捐赠的款物专门用于文物保护，任何单位或者个人", "", "侵占、挪用"⟩
theorem rule_b2b559d2d279_9 (e : Evidence) :
    review check_b2b559d2d279_9 e = .conflict ↔ conflictFacts check_b2b559d2d279_9 e :=
  conflict_iff check_b2b559d2d279_9 e
example : tests check_b2b559d2d279_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十六条（节选）　安装使用自动报警、灭火、避雷等设施不得对文物建筑造成破坏。
直接禁止行为
-/
def check_b2b559d2d279_26 : Rule := ⟨.direct, "安装使用自动报警、灭火、避雷等设施", "", "对文物建筑造成破坏"⟩
theorem rule_b2b559d2d279_26 (e : Evidence) :
    review check_b2b559d2d279_26 e = .conflict ↔ conflictFacts check_b2b559d2d279_26 e :=
  conflict_iff check_b2b559d2d279_26 e
example : tests check_b2b559d2d279_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十一条（节选）　其他任何组织或者个人不得向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_39d6bb55eb58_11 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_39d6bb55eb58_11 (e : Evidence) :
    review check_39d6bb55eb58_11 e = .conflict ↔ conflictFacts check_39d6bb55eb58_11 e :=
  conflict_iff check_39d6bb55eb58_11 e
example : tests check_39d6bb55eb58_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十六条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_68cbbe0d7045_16 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_68cbbe0d7045_16 (e : Evidence) :
    review check_68cbbe0d7045_16 e = .conflict ↔ conflictFacts check_68cbbe0d7045_16 e :=
  conflict_iff check_68cbbe0d7045_16 e
example : tests check_68cbbe0d7045_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十一条（节选）　禁止在饮用水水源保护区设置排污口。
直接禁止行为
-/
def check_68cbbe0d7045_21 : Rule := ⟨.direct, "", "", "在饮用水水源保护区设置排污口"⟩
theorem rule_68cbbe0d7045_21 (e : Evidence) :
    review check_68cbbe0d7045_21 e = .conflict ↔ conflictFacts check_68cbbe0d7045_21 e :=
  conflict_iff check_68cbbe0d7045_21 e
example : tests check_68cbbe0d7045_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十八条（节选）　禁止在河道、湖泊、水库、渠道内弃置垃圾、堆放阻碍行洪的物体和种植阻碍行洪的林木及高秆作物。
直接禁止行为
-/
def check_68cbbe0d7045_28 : Rule := ⟨.direct, "", "", "在河道、湖泊、水库、渠道内弃置垃圾、堆放阻碍行洪的物体和种植阻碍行洪的林木及高秆作物"⟩
theorem rule_68cbbe0d7045_28 (e : Evidence) :
    review check_68cbbe0d7045_28 e = .conflict ↔ conflictFacts check_68cbbe0d7045_28 e :=
  conflict_iff check_68cbbe0d7045_28 e
example : tests check_68cbbe0d7045_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十三条（节选）　禁止无计量设备取用水。
直接禁止行为
-/
def check_68cbbe0d7045_53 : Rule := ⟨.direct, "", "", "无计量设备取用水"⟩
theorem rule_68cbbe0d7045_53 (e : Evidence) :
    review check_68cbbe0d7045_53 e = .conflict ↔ conflictFacts check_68cbbe0d7045_53 e :=
  conflict_iff check_68cbbe0d7045_53 e
example : tests check_68cbbe0d7045_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十三条（节选）　不得在右侧路肩上或者应急车道内行驶、停车。
直接禁止行为
-/
def check_50416c5d08e1_43 : Rule := ⟨.direct, "", "", "在右侧路肩上或者应急车道内行驶、停车"⟩
theorem rule_50416c5d08e1_43 (e : Evidence) :
    review check_50416c5d08e1_43 e = .conflict ↔ conflictFacts check_50416c5d08e1_43 e :=
  conflict_iff check_50416c5d08e1_43 e
example : tests check_50416c5d08e1_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十四条（节选）　建设工程发包单位不得迫使承包方以低于成本的价格竞标。
直接禁止行为
-/
def check_71241f330ea1_24 : Rule := ⟨.direct, "建设工程发包单位", "", "迫使承包方以低于成本的价格竞标"⟩
theorem rule_71241f330ea1_24 (e : Evidence) :
    review check_71241f330ea1_24 e = .conflict ↔ conflictFacts check_71241f330ea1_24 e :=
  conflict_iff check_71241f330ea1_24 e
example : tests check_71241f330ea1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三十五条（节选）　建设、施工单位不得采购、使用不合格或者不符合安全生产要求的施工设备、建筑材料、建筑构配件和安全防护用具等产品。
直接禁止行为
-/
def check_71241f330ea1_35 : Rule := ⟨.direct, "建设、施工单位", "", "采购、使用不合格或者不符合安全生产要求的施工设备、建筑材料、建筑构配件和安全防护用具等产品"⟩
theorem rule_71241f330ea1_35 (e : Evidence) :
    review check_71241f330ea1_35 e = .conflict ↔ conflictFacts check_71241f330ea1_35 e :=
  conflict_iff check_71241f330ea1_35 e
example : tests check_71241f330ea1_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十七条（节选）　律师助理参加庭审仅能从事相关辅助工作，不得发表辩护、代理意见。
直接禁止行为
-/
def check_bc4e25ffa328_27 : Rule := ⟨.direct, "律师助理参加庭审仅能从事相关辅助工作，", "", "发表辩护、代理意见"⟩
theorem rule_bc4e25ffa328_27 (e : Evidence) :
    review check_bc4e25ffa328_27 e = .conflict ↔ conflictFacts check_bc4e25ffa328_27 e :=
  conflict_iff check_bc4e25ffa328_27 e
example : tests check_bc4e25ffa328_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十二条（节选）　曾经或者仍在担任仲裁员的律师，不得承办与本人担任仲裁员办理过的案件有利益冲突的法律事务。
直接禁止行为
-/
def check_bc4e25ffa328_32 : Rule := ⟨.direct, "曾经或者仍在担任仲裁员的律师，", "", "承办与本人担任仲裁员办理过的案件有利益冲突的法律事务"⟩
theorem rule_bc4e25ffa328_32 (e : Evidence) :
    review check_bc4e25ffa328_32 e = .conflict ↔ conflictFacts check_bc4e25ffa328_32 e :=
  conflict_iff check_bc4e25ffa328_32 e
example : tests check_bc4e25ffa328_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十四条（节选）　律师承办业务，不得利用提供法律服务的便利牟取当事人争议的权益；
直接禁止行为
-/
def check_bc4e25ffa328_34 : Rule := ⟨.direct, "律师承办业务，", "", "利用提供法律服务的便利牟取当事人争议的权益"⟩
theorem rule_bc4e25ffa328_34 (e : Evidence) :
    review check_bc4e25ffa328_34 e = .conflict ↔ conflictFacts check_bc4e25ffa328_34 e :=
  conflict_iff check_bc4e25ffa328_34 e
example : tests check_bc4e25ffa328_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第二十一条（节选）　当事人不得采用欺骗手段骗取技术合同认定登记证明或者伪造、涂改技术合同认定登记证明。
直接禁止行为
-/
def check_e3ca36c8df5f_21 : Rule := ⟨.direct, "当事人", "", "采用欺骗手段骗取技术合同认定登记证明或者伪造、涂改技术合同认定登记证明"⟩
theorem rule_e3ca36c8df5f_21 (e : Evidence) :
    review check_e3ca36c8df5f_21 e = .conflict ↔ conflictFacts check_e3ca36c8df5f_21 e :=
  conflict_iff check_e3ca36c8df5f_21 e
example : tests check_e3ca36c8df5f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十二条（节选）　禁止任何带有侮辱、歧视少数民族内容的语言、文字、图片、美术作品、音像、广告、广播、电影、电视和其他文艺活动。
直接禁止行为
-/
def check_3a2385d78f22_12 : Rule := ⟨.direct, "", "", "任何带有侮辱、歧视少数民族内容的语言、文字、图片、美术作品、音像、广告、广播、电影、电视和其他文艺活动"⟩
theorem rule_3a2385d78f22_12 (e : Evidence) :
    review check_3a2385d78f22_12 e = .conflict ↔ conflictFacts check_3a2385d78f22_12 e :=
  conflict_iff check_3a2385d78f22_12 e
example : tests check_3a2385d78f22_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十三条（节选）　各级人民政府要合理分配和使用国家用于扶持散居少数民族发展生产、教育和改善生活条件的各种专项资金，任何单位和个人不得扣减、截留或者挪用。
直接禁止行为
-/
def check_3a2385d78f22_23 : Rule := ⟨.direct, "各级人民政府要合理分配和使用国家用于扶持散居少数民族发展生产、教育和改善生活条件的各种专项资金，任何单位和个人", "", "扣减、截留或者挪用"⟩
theorem rule_3a2385d78f22_23 (e : Evidence) :
    review check_3a2385d78f22_23 e = .conflict ↔ conflictFacts check_3a2385d78f22_23 e :=
  conflict_iff check_3a2385d78f22_23 e
example : tests check_3a2385d78f22_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第十一条（节选）　新闻单位的新闻采集、编辑部门不得从事广告和其他经营活动。
直接禁止行为
-/
def check_8a75f6250797_11 : Rule := ⟨.direct, "新闻单位的新闻采集、编辑部门", "", "从事广告和其他经营活动"⟩
theorem rule_8a75f6250797_11 (e : Evidence) :
    review check_8a75f6250797_11 e = .conflict ↔ conflictFacts check_8a75f6250797_11 e :=
  conflict_iff check_8a75f6250797_11 e
example : tests check_8a75f6250797_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第十二条（节选）　新闻单位采集、编辑、发表新闻不得以任何形式收取费用。
直接禁止行为
-/
def check_8a75f6250797_12 : Rule := ⟨.direct, "新闻单位采集、编辑、发表新闻", "", "以任何形式收取费用"⟩
theorem rule_8a75f6250797_12 (e : Evidence) :
    review check_8a75f6250797_12 e = .conflict ↔ conflictFacts check_8a75f6250797_12 e :=
  conflict_iff check_8a75f6250797_12 e
example : tests check_8a75f6250797_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十三条（节选）　已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_861609c9625e_13 : Rule := ⟨.direct, "已在户籍所在村或者居住村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_861609c9625e_13 (e : Evidence) :
    review check_861609c9625e_13 e = .conflict ↔ conflictFacts check_861609c9625e_13 e :=
  conflict_iff check_861609c9625e_13 e
example : tests check_861609c9625e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十六条（节选）　两种方式不得同时采用。
直接禁止行为
-/
def check_861609c9625e_16 : Rule := ⟨.direct, "两种方式", "", "同时采用"⟩
theorem rule_861609c9625e_16 (e : Evidence) :
    review check_861609c9625e_16 e = .conflict ↔ conflictFacts check_861609c9625e_16 e :=
  conflict_iff check_861609c9625e_16 e
example : tests check_861609c9625e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十一条（节选）　依法确定的村民委员会成员候选人，任何组织或者个人不得调整或者变更。
直接禁止行为
-/
def check_861609c9625e_21 : Rule := ⟨.direct, "依法确定的村民委员会成员候选人，任何组织或者个人", "", "调整或者变更"⟩
theorem rule_861609c9625e_21 (e : Evidence) :
    review check_861609c9625e_21 e = .conflict ↔ conflictFacts check_861609c9625e_21 e :=
  conflict_iff check_861609c9625e_21 e
example : tests check_861609c9625e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十六条（节选）　受委托人不得接受超过两个人的委托。
直接禁止行为
-/
def check_861609c9625e_26 : Rule := ⟨.direct, "受委托人", "", "接受超过两个人的委托"⟩
theorem rule_861609c9625e_26 (e : Evidence) :
    review check_861609c9625e_26 e = .conflict ↔ conflictFacts check_861609c9625e_26 e :=
  conflict_iff check_861609c9625e_26 e
example : tests check_861609c9625e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十三条（节选）　非出纳人员不得保管现金。
直接禁止行为
-/
def check_59bcded3f42a_13 : Rule := ⟨.direct, "非出纳人员", "", "保管现金"⟩
theorem rule_59bcded3f42a_13 (e : Evidence) :
    review check_59bcded3f42a_13 e = .conflict ↔ conflictFacts check_59bcded3f42a_13 e :=
  conflict_iff check_59bcded3f42a_13 e
example : tests check_59bcded3f42a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十二条（节选）　禁止任何单位和个人哄抢、破坏、侵吞、私分或者非法查封、扣押、冻结、没收村集体所有的固定资产和产品物资。
直接禁止行为
-/
def check_59bcded3f42a_22 : Rule := ⟨.direct, "", "", "任何单位和个人哄抢、破坏、侵吞、私分或者非法查封、扣押、冻结、没收村集体所有的固定资产和产品物资"⟩
theorem rule_59bcded3f42a_22 (e : Evidence) :
    review check_59bcded3f42a_22 e = .conflict ↔ conflictFacts check_59bcded3f42a_22 e :=
  conflict_iff check_59bcded3f42a_22 e
example : tests check_59bcded3f42a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十一条（节选）　任何人不得打击报复财会人员。
直接禁止行为
-/
def check_59bcded3f42a_31 : Rule := ⟨.direct, "任何人", "", "打击报复财会人员"⟩
theorem rule_59bcded3f42a_31 (e : Evidence) :
    review check_59bcded3f42a_31 e = .conflict ↔ conflictFacts check_59bcded3f42a_31 e :=
  conflict_iff check_59bcded3f42a_31 e
example : tests check_59bcded3f42a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十三条（节选）　村和村集体经济组织的主要负责人及其直系亲属不得担任民主理财小组成员。
直接禁止行为
-/
def check_59bcded3f42a_33 : Rule := ⟨.direct, "村和村集体经济组织的主要负责人及其直系亲属", "", "担任民主理财小组成员"⟩
theorem rule_59bcded3f42a_33 (e : Evidence) :
    review check_59bcded3f42a_33 e = .conflict ↔ conflictFacts check_59bcded3f42a_33 e :=
  conflict_iff check_59bcded3f42a_33 e
example : tests check_59bcded3f42a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十二条（节选）　目录中不得有地区歧视和变相推荐的内容。
直接禁止行为
-/
def check_b8f215997880_12 : Rule := ⟨.direct, "目录中", "", "有地区歧视和变相推荐的内容"⟩
theorem rule_b8f215997880_12 (e : Evidence) :
    review check_b8f215997880_12 e = .conflict ↔ conflictFacts check_b8f215997880_12 e :=
  conflict_iff check_b8f215997880_12 e
example : tests check_b8f215997880_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十七条（节选）　不符合民用建筑节能标准的民用建筑工程，不得批准开工建设；
直接禁止行为
-/
def check_b8f215997880_17 : Rule := ⟨.direct, "不符合民用建筑节能标准的民用建筑工程，", "", "批准开工建设"⟩
theorem rule_b8f215997880_17 (e : Evidence) :
    review check_b8f215997880_17 e = .conflict ↔ conflictFacts check_b8f215997880_17 e :=
  conflict_iff check_b8f215997880_17 e
example : tests check_b8f215997880_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十一条（节选）　在设区的市城市规划区范围内新建、改建、扩建民用建筑工程，禁止使用实心粘土砖。
直接禁止行为
-/
def check_b8f215997880_21 : Rule := ⟨.direct, "在设区的市城市规划区范围内新建、改建、扩建民用建筑工程，", "", "使用实心粘土砖"⟩
theorem rule_b8f215997880_21 (e : Evidence) :
    review check_b8f215997880_21 e = .conflict ↔ conflictFacts check_b8f215997880_21 e :=
  conflict_iff check_b8f215997880_21 e
example : tests check_b8f215997880_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十六条（节选）　建筑装饰装修不得损坏、挪用或者改造、停用消防设施、器材。
直接禁止行为
-/
def check_a922e41480ae_16 : Rule := ⟨.direct, "建筑装饰装修", "", "损坏、挪用或者改造、停用消防设施、器材"⟩
theorem rule_a922e41480ae_16 (e : Evidence) :
    review check_a922e41480ae_16 e = .conflict ↔ conflictFacts check_a922e41480ae_16 e :=
  conflict_iff check_a922e41480ae_16 e
example : tests check_a922e41480ae_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十四条（节选）　税务机关不得违反法律、行政法规的规定开征、停征、多征、少征、提前征收、延缓征收或者摊派税款。
直接禁止行为
-/
def check_f6a8a87281b7_54 : Rule := ⟨.direct, "税务机关", "", "违反法律、行政法规的规定开征、停征、多征、少征、提前征收、延缓征收或者摊派税款"⟩
theorem rule_f6a8a87281b7_54 (e : Evidence) :
    review check_f6a8a87281b7_54 e = .conflict ↔ conflictFacts check_f6a8a87281b7_54 e :=
  conflict_iff check_f6a8a87281b7_54 e
example : tests check_f6a8a87281b7_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第二十九条（节选）　其他任何组织和个人不得向社会发布灾害性天气警报和气象灾害预警信息。
直接禁止行为
-/
def check_4f4e48859405_29 : Rule := ⟨.direct, "其他任何组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信息"⟩
theorem rule_4f4e48859405_29 (e : Evidence) :
    review check_4f4e48859405_29 e = .conflict ↔ conflictFacts check_4f4e48859405_29 e :=
  conflict_iff check_4f4e48859405_29 e
example : tests check_4f4e48859405_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十七条（节选）　禁止在堤顶、坝顶、闸桥行驶超过工程承载能力的车辆、履带拖拉机及雨后泥泞行车。
直接禁止行为
-/
def check_7c2b09fcee1e_27 : Rule := ⟨.direct, "", "", "在堤顶、坝顶、闸桥行驶超过工程承载能力的车辆、履带拖拉机及雨后泥泞行车"⟩
theorem rule_7c2b09fcee1e_27 (e : Evidence) :
    review check_7c2b09fcee1e_27 e = .conflict ↔ conflictFacts check_7c2b09fcee1e_27 e :=
  conflict_iff check_7c2b09fcee1e_27 e
example : tests check_7c2b09fcee1e_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十八条（节选）　禁止向河道、渠道、水库及其他水域排放超标准污水或者弃置固体废物。
直接禁止行为
-/
def check_7c2b09fcee1e_28 : Rule := ⟨.direct, "", "", "向河道、渠道、水库及其他水域排放超标准污水或者弃置固体废物"⟩
theorem rule_7c2b09fcee1e_28 (e : Evidence) :
    review check_7c2b09fcee1e_28 e = .conflict ↔ conflictFacts check_7c2b09fcee1e_28 e :=
  conflict_iff check_7c2b09fcee1e_28 e
example : tests check_7c2b09fcee1e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十七条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_2fc163dd2369_17 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_2fc163dd2369_17 (e : Evidence) :
    review check_2fc163dd2369_17 e = .conflict ↔ conflictFacts check_2fc163dd2369_17 e :=
  conflict_iff check_2fc163dd2369_17 e
example : tests check_2fc163dd2369_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十八条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_2fc163dd2369_18 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_2fc163dd2369_18 (e : Evidence) :
    review check_2fc163dd2369_18 e = .conflict ↔ conflictFacts check_2fc163dd2369_18 e :=
  conflict_iff check_2fc163dd2369_18 e
example : tests check_2fc163dd2369_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十四条（节选）　启用蓄滞洪区，任何单位和个人不得阻拦、拖延。
直接禁止行为
-/
def check_6f3c9167d9fc_24 : Rule := ⟨.direct, "启用蓄滞洪区，任何单位和个人", "", "阻拦、拖延"⟩
theorem rule_6f3c9167d9fc_24 (e : Evidence) :
    review check_6f3c9167d9fc_24 e = .conflict ↔ conflictFacts check_6f3c9167d9fc_24 e :=
  conflict_iff check_6f3c9167d9fc_24 e
example : tests check_6f3c9167d9fc_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十二条（节选）　禁止违反禁渔区、禁渔期的规定从事捕捞活动。
直接禁止行为
-/
def check_6f3c9167d9fc_42 : Rule := ⟨.direct, "", "", "违反禁渔区、禁渔期的规定从事捕捞活动"⟩
theorem rule_6f3c9167d9fc_42 (e : Evidence) :
    review check_6f3c9167d9fc_42 e = .conflict ↔ conflictFacts check_6f3c9167d9fc_42 e :=
  conflict_iff check_6f3c9167d9fc_42 e
example : tests check_6f3c9167d9fc_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十四条（节选）　药品生产、经营企业不得以展示会、博览会、交易会、订货会、产品宣传会等方式现货销售药品。
直接禁止行为
-/
def check_e832468b6ebf_34 : Rule := ⟨.direct, "药品生产、经营企业", "", "以展示会、博览会、交易会、订货会、产品宣传会等方式现货销售药品"⟩
theorem rule_e832468b6ebf_34 (e : Evidence) :
    review check_e832468b6ebf_34 e = .conflict ↔ conflictFacts check_e832468b6ebf_34 e :=
  conflict_iff check_e832468b6ebf_34 e
example : tests check_e832468b6ebf_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十六条（节选）　人员密集场所不得在门窗上设置影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_7f6d626aee9b_36 : Rule := ⟨.direct, "人员密集场所", "", "在门窗上设置影响逃生和灭火救援的障碍物"⟩
theorem rule_7f6d626aee9b_36 (e : Evidence) :
    review check_7f6d626aee9b_36 e = .conflict ↔ conflictFacts check_7f6d626aee9b_36 e :=
  conflict_iff check_7f6d626aee9b_36 e
example : tests check_7f6d626aee9b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十三条（节选）　禁止携带电动摩托车、电动自行车及其电池进入电梯轿厢。
直接禁止行为
-/
def check_7f6d626aee9b_43 : Rule := ⟨.direct, "", "", "携带电动摩托车、电动自行车及其电池进入电梯轿厢"⟩
theorem rule_7f6d626aee9b_43 (e : Evidence) :
    review check_7f6d626aee9b_43 e = .conflict ↔ conflictFacts check_7f6d626aee9b_43 e :=
  conflict_iff check_7f6d626aee9b_43 e
example : tests check_7f6d626aee9b_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十八条（节选）　住房和城乡建设主管部门、消防救援机构及其工作人员不得利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位。
直接禁止行为
-/
def check_7f6d626aee9b_68 : Rule := ⟨.direct, "住房和城乡建设主管部门、消防救援机构及其工作人员", "", "利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位"⟩
theorem rule_7f6d626aee9b_68 (e : Evidence) :
    review check_7f6d626aee9b_68 e = .conflict ↔ conflictFacts check_7f6d626aee9b_68 e :=
  conflict_iff check_7f6d626aee9b_68 e
example : tests check_7f6d626aee9b_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第七条（节选）　价格主管部门、提出机关及其工作人员不得泄露价格认定工作中涉及的国家秘密、工作秘密、商业秘密和个人信息。
直接禁止行为
-/
def check_a2ba1dbb9968_7 : Rule := ⟨.direct, "价格主管部门、提出机关及其工作人员", "", "泄露价格认定工作中涉及的国家秘密、工作秘密、商业秘密和个人信息"⟩
theorem rule_a2ba1dbb9968_7 (e : Evidence) :
    review check_a2ba1dbb9968_7 e = .conflict ↔ conflictFacts check_a2ba1dbb9968_7 e :=
  conflict_iff check_a2ba1dbb9968_7 e
example : tests check_a2ba1dbb9968_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十三条（节选）　禁止将有清真饮食习惯少数民族禁食的食品带入生产经营清真食品的场所。
直接禁止行为
-/
def check_68f1d18be020_13 : Rule := ⟨.direct, "", "", "将有清真饮食习惯少数民族禁食的食品带入生产经营清真食品的场所"⟩
theorem rule_68f1d18be020_13 (e : Evidence) :
    review check_68f1d18be020_13 e = .conflict ↔ conflictFacts check_68f1d18be020_13 e :=
  conflict_iff check_68f1d18be020_13 e
example : tests check_68f1d18be020_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十五条（节选）　生产经营清真食品单位的字号、食品名称、专用包装物、广告用语或图像，不得含有有清真饮食习惯少数民族忌讳的内容。
直接禁止行为
-/
def check_68f1d18be020_15 : Rule := ⟨.direct, "生产经营清真食品单位的字号、食品名称、专用包装物、广告用语或图像，", "", "含有有清真饮食习惯少数民族忌讳的内容"⟩
theorem rule_68f1d18be020_15 (e : Evidence) :
    review check_68f1d18be020_15 e = .conflict ↔ conflictFacts check_68f1d18be020_15 e :=
  conflict_iff check_68f1d18be020_15 e
example : tests check_68f1d18be020_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十八条（节选）　禁止捕捞有重要经济价值的水生动物苗种。
直接禁止行为
-/
def check_02a90266dee8_28 : Rule := ⟨.direct, "", "", "捕捞有重要经济价值的水生动物苗种"⟩
theorem rule_02a90266dee8_28 (e : Evidence) :
    review check_02a90266dee8_28 e = .conflict ↔ conflictFacts check_02a90266dee8_28 e :=
  conflict_iff check_02a90266dee8_28 e
example : tests check_02a90266dee8_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十九条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
直接禁止行为
-/
def check_02a90266dee8_39 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_02a90266dee8_39 (e : Evidence) :
    review check_02a90266dee8_39 e = .conflict ↔ conflictFacts check_02a90266dee8_39 e :=
  conflict_iff check_02a90266dee8_39 e
example : tests check_02a90266dee8_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十六条（节选）　禁止使用国家禁用或者淘汰的饲料和饲料添加剂。
直接禁止行为
-/
def check_02a90266dee8_46 : Rule := ⟨.direct, "", "", "使用国家禁用或者淘汰的饲料和饲料添加剂"⟩
theorem rule_02a90266dee8_46 (e : Evidence) :
    review check_02a90266dee8_46 e = .conflict ↔ conflictFacts check_02a90266dee8_46 e :=
  conflict_iff check_02a90266dee8_46 e
example : tests check_02a90266dee8_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十条（节选）　禁止采取冲滩方式进行船舶拆解作业。
直接禁止行为
-/
def check_aadfa7586b43_30 : Rule := ⟨.direct, "", "", "采取冲滩方式进行船舶拆解作业"⟩
theorem rule_aadfa7586b43_30 (e : Evidence) :
    review check_aadfa7586b43_30 e = .conflict ↔ conflictFacts check_aadfa7586b43_30 e :=
  conflict_iff check_aadfa7586b43_30 e
example : tests check_aadfa7586b43_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十一条（节选）　禁止利用养殖渔业船舶从事捕捞作业。
直接禁止行为
-/
def check_aadfa7586b43_31 : Rule := ⟨.direct, "", "", "利用养殖渔业船舶从事捕捞作业"⟩
theorem rule_aadfa7586b43_31 (e : Evidence) :
    review check_aadfa7586b43_31 e = .conflict ↔ conflictFacts check_aadfa7586b43_31 e :=
  conflict_iff check_aadfa7586b43_31 e
example : tests check_aadfa7586b43_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第十三条（节选）　在燃气管网覆盖范围内，不得另外建设独立的管道供气设施。
直接禁止行为
-/
def check_b321c6bf1871_13 : Rule := ⟨.direct, "在燃气管网覆盖范围内，", "", "另外建设独立的管道供气设施"⟩
theorem rule_b321c6bf1871_13 (e : Evidence) :
    review check_b321c6bf1871_13 e = .conflict ↔ conflictFacts check_b321c6bf1871_13 e :=
  conflict_iff check_b321c6bf1871_13 e
example : tests check_b321c6bf1871_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十七条（节选）　禁止介水传播的疾病患者入池洗浴和游泳。
直接禁止行为
-/
def check_b40629d06a8d_17 : Rule := ⟨.direct, "", "", "介水传播的疾病患者入池洗浴和游泳"⟩
theorem rule_b40629d06a8d_17 (e : Evidence) :
    review check_b40629d06a8d_17 e = .conflict ↔ conflictFacts check_b40629d06a8d_17 e :=
  conflict_iff check_b40629d06a8d_17 e
example : tests check_b40629d06a8d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十条（节选）　禁止未成年人吸烟。
直接禁止行为
-/
def check_b40629d06a8d_20 : Rule := ⟨.direct, "", "", "未成年人吸烟"⟩
theorem rule_b40629d06a8d_20 (e : Evidence) :
    review check_b40629d06a8d_20 e = .conflict ↔ conflictFacts check_b40629d06a8d_20 e :=
  conflict_iff check_b40629d06a8d_20 e
example : tests check_b40629d06a8d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十八条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_f605177db084_28 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_f605177db084_28 (e : Evidence) :
    review check_f605177db084_28 e = .conflict ↔ conflictFacts check_f605177db084_28 e :=
  conflict_iff check_f605177db084_28 e
example : tests check_f605177db084_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第十三条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_11bc839b1335_13 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_11bc839b1335_13 (e : Evidence) :
    review check_11bc839b1335_13 e = .conflict ↔ conflictFacts check_11bc839b1335_13 e :=
  conflict_iff check_11bc839b1335_13 e
example : tests check_11bc839b1335_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十一条（节选）　从事施工、生产、种植树木等活动，不得危及通信线路等电信设施的安全或者妨碍线路畅通。
直接禁止行为
-/
def check_a9ba5b68939c_21 : Rule := ⟨.direct, "从事施工、生产、种植树木等活动，", "", "危及通信线路等电信设施的安全或者妨碍线路畅通"⟩
theorem rule_a9ba5b68939c_21 (e : Evidence) :
    review check_a9ba5b68939c_21 e = .conflict ↔ conflictFacts check_a9ba5b68939c_21 e :=
  conflict_iff check_a9ba5b68939c_21 e
example : tests check_a9ba5b68939c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第五十五条（节选）　通信、广播电视、燃气等线路管线设施与电力线路设施之间一般不得交叉跨越、搭挂。
直接禁止行为
-/
def check_7cba8fe9d43a_55 : Rule := ⟨.direct, "通信、广播电视、燃气等线路管线设施与电力线路设施之间一般", "", "交叉跨越、搭挂"⟩
theorem rule_7cba8fe9d43a_55 (e : Evidence) :
    review check_7cba8fe9d43a_55 e = .conflict ↔ conflictFacts check_7cba8fe9d43a_55 e :=
  conflict_iff check_7cba8fe9d43a_55 e
example : tests check_7cba8fe9d43a_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十八条（节选）　禁止电动自行车进入载人电梯。
直接禁止行为
-/
def check_5929cc01053f_28 : Rule := ⟨.direct, "", "", "电动自行车进入载人电梯"⟩
theorem rule_5929cc01053f_28 (e : Evidence) :
    review check_5929cc01053f_28 e = .conflict ↔ conflictFacts check_5929cc01053f_28 e :=
  conflict_iff check_5929cc01053f_28 e
example : tests check_5929cc01053f_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十九条（节选）　禁止在建筑物的公共门厅、疏散通道、楼梯间、安全出口和人员密集场所等公共区域停放电动自行车或者为电动自行车充电。
直接禁止行为
-/
def check_5929cc01053f_29 : Rule := ⟨.direct, "", "", "在建筑物的公共门厅、疏散通道、楼梯间、安全出口和人员密集场所等公共区域停放电动自行车或者为电动自行车充电"⟩
theorem rule_5929cc01053f_29 (e : Evidence) :
    review check_5929cc01053f_29 e = .conflict ↔ conflictFacts check_5929cc01053f_29 e :=
  conflict_iff check_5929cc01053f_29 e
example : tests check_5929cc01053f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十七条（节选）　畜禽定点屠宰厂（点）以及其他任何单位或者个人不得对畜禽、畜禽产品注水或者注入其他物质。
直接禁止行为
-/
def check_66b50374a6d6_27 : Rule := ⟨.direct, "畜禽定点屠宰厂（点）以及其他任何单位或者个人", "", "对畜禽、畜禽产品注水或者注入其他物质"⟩
theorem rule_66b50374a6d6_27 (e : Evidence) :
    review check_66b50374a6d6_27 e = .conflict ↔ conflictFacts check_66b50374a6d6_27 e :=
  conflict_iff check_66b50374a6d6_27 e
example : tests check_66b50374a6d6_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十八条（节选）　禁止为违法从事畜禽屠宰活动的单位或者个人提供屠宰场所、产品储存设施；
直接禁止行为
-/
def check_66b50374a6d6_28 : Rule := ⟨.direct, "", "", "为违法从事畜禽屠宰活动的单位或者个人提供屠宰场所、产品储存设施"⟩
theorem rule_66b50374a6d6_28 (e : Evidence) :
    review check_66b50374a6d6_28 e = .conflict ↔ conflictFacts check_66b50374a6d6_28 e :=
  conflict_iff check_66b50374a6d6_28 e
example : tests check_66b50374a6d6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第五十九条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事畜禽屠宰经营管理活动。
直接禁止行为
-/
def check_66b50374a6d6_59 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事畜禽屠宰经营管理活动"⟩
theorem rule_66b50374a6d6_59 (e : Evidence) :
    review check_66b50374a6d6_59 e = .conflict ↔ conflictFacts check_66b50374a6d6_59 e :=
  conflict_iff check_66b50374a6d6_59 e
example : tests check_66b50374a6d6_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十八条（节选）　禁止任何单位和个人进入他人依法设立的国有矿山企业和其他矿山企业矿区范围内采矿。
直接禁止行为
-/
def check_b5e7776a47e1_28 : Rule := ⟨.direct, "", "", "任何单位和个人进入他人依法设立的国有矿山企业和其他矿山企业矿区范围内采矿"⟩
theorem rule_b5e7776a47e1_28 (e : Evidence) :
    review check_b5e7776a47e1_28 e = .conflict ↔ conflictFacts check_b5e7776a47e1_28 e :=
  conflict_iff check_b5e7776a47e1_28 e
example : tests check_b5e7776a47e1_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十八条（节选）　严禁破坏矿产资源。
直接禁止行为
-/
def check_b5e7776a47e1_38 : Rule := ⟨.direct, "", "", "破坏矿产资源"⟩
theorem rule_b5e7776a47e1_38 (e : Evidence) :
    review check_b5e7776a47e1_38 e = .conflict ↔ conflictFacts check_b5e7776a47e1_38 e :=
  conflict_iff check_b5e7776a47e1_38 e
example : tests check_b5e7776a47e1_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第九条（节选）　不具备合法手续和居住安全条件的房屋及地下储藏室、车库、卫生间、厨房、过道、阳台等非居住空间，不得出租用作居住。
直接禁止行为
-/
def check_4158a3f5597b_9 : Rule := ⟨.direct, "不具备合法手续和居住安全条件的房屋及地下储藏室、车库、卫生间、厨房、过道、阳台等非居住空间，", "", "出租用作居住"⟩
theorem rule_4158a3f5597b_9 (e : Evidence) :
    review check_4158a3f5597b_9 e = .conflict ↔ conflictFacts check_4158a3f5597b_9 e :=
  conflict_iff check_4158a3f5597b_9 e
example : tests check_4158a3f5597b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十三条（节选）　办理租赁房屋信息登记不得收取费用。
直接禁止行为
-/
def check_4158a3f5597b_13 : Rule := ⟨.direct, "办理租赁房屋信息登记", "", "收取费用"⟩
theorem rule_4158a3f5597b_13 (e : Evidence) :
    review check_4158a3f5597b_13 e = .conflict ↔ conflictFacts check_4158a3f5597b_13 e :=
  conflict_iff check_4158a3f5597b_13 e
example : tests check_4158a3f5597b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第十七条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门、单位的负责人和有关人员，不得授意、指使、强令统计调查对象提供虚假统计资料。
直接禁止行为
-/
def check_874a5b5acecb_17 : Rule := ⟨.direct, "各级人民政府、县级以上人民政府统计机构和有关部门、单位的负责人和有关人员，", "", "授意、指使、强令统计调查对象提供虚假统计资料"⟩
theorem rule_874a5b5acecb_17 (e : Evidence) :
    review check_874a5b5acecb_17 e = .conflict ↔ conflictFacts check_874a5b5acecb_17 e :=
  conflict_iff check_874a5b5acecb_17 e
example : tests check_874a5b5acecb_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十八条（节选）　城市新建街道两侧不得修建实体围墙。
直接禁止行为
-/
def check_9227b2ae6c0c_28 : Rule := ⟨.direct, "城市新建街道两侧", "", "修建实体围墙"⟩
theorem rule_9227b2ae6c0c_28 (e : Evidence) :
    review check_9227b2ae6c0c_28 e = .conflict ↔ conflictFacts check_9227b2ae6c0c_28 e :=
  conflict_iff check_9227b2ae6c0c_28 e
example : tests check_9227b2ae6c0c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第九条（节选）　不得通过批量注册或者操纵用户账号等形式组织制作、复制、发布、传播网络虚假信息。
直接禁止行为
-/
def check_995bdd4c388d_9 : Rule := ⟨.direct, "", "", "通过批量注册或者操纵用户账号等形式组织制作、复制、发布、传播网络虚假信息"⟩
theorem rule_995bdd4c388d_9 (e : Evidence) :
    review check_995bdd4c388d_9 e = .conflict ↔ conflictFacts check_995bdd4c388d_9 e :=
  conflict_iff check_995bdd4c388d_9 e
example : tests check_995bdd4c388d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_278e2a2c3dd0_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_278e2a2c3dd0_3 (e : Evidence) :
    review check_278e2a2c3dd0_3 e = .conflict ↔ conflictFacts check_278e2a2c3dd0_3 e :=
  conflict_iff check_278e2a2c3dd0_3 e
example : tests check_278e2a2c3dd0_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十条（节选）　赡养人不得违背老年人意愿将其与配偶分开赡养。
直接禁止行为
-/
def check_278e2a2c3dd0_10 : Rule := ⟨.direct, "赡养人", "", "违背老年人意愿将其与配偶分开赡养"⟩
theorem rule_278e2a2c3dd0_10 (e : Evidence) :
    review check_278e2a2c3dd0_10 e = .conflict ↔ conflictFacts check_278e2a2c3dd0_10 e :=
  conflict_iff check_278e2a2c3dd0_10 e
example : tests check_278e2a2c3dd0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十八条（节选）　禁止对老年人实施家庭暴力。
直接禁止行为
-/
def check_278e2a2c3dd0_18 : Rule := ⟨.direct, "", "", "对老年人实施家庭暴力"⟩
theorem rule_278e2a2c3dd0_18 (e : Evidence) :
    review check_278e2a2c3dd0_18 e = .conflict ↔ conflictFacts check_278e2a2c3dd0_18 e :=
  conflict_iff check_278e2a2c3dd0_18 e
example : tests check_278e2a2c3dd0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第三十四条（节选）　禁止新建并限期淘汰不符合国家产业政策的高耗水产业项目。
直接禁止行为
-/
def check_353a25516855_34 : Rule := ⟨.direct, "", "", "新建并限期淘汰不符合国家产业政策的高耗水产业项目"⟩
theorem rule_353a25516855_34 (e : Evidence) :
    review check_353a25516855_34 e = .conflict ↔ conflictFacts check_353a25516855_34 e :=
  conflict_iff check_353a25516855_34 e
example : tests check_353a25516855_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第三十七条（节选）　禁止生产、进口、销售列入国家淘汰名录的用水产品和设备。
直接禁止行为
-/
def check_353a25516855_37 : Rule := ⟨.direct, "", "", "生产、进口、销售列入国家淘汰名录的用水产品和设备"⟩
theorem rule_353a25516855_37 (e : Evidence) :
    review check_353a25516855_37 e = .conflict ↔ conflictFacts check_353a25516855_37 e :=
  conflict_iff check_353a25516855_37 e
example : tests check_353a25516855_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十四条（节选）　城市绿化不得利用地下水。
直接禁止行为
-/
def check_353a25516855_44 : Rule := ⟨.direct, "城市绿化", "", "利用地下水"⟩
theorem rule_353a25516855_44 (e : Evidence) :
    review check_353a25516855_44 e = .conflict ↔ conflictFacts check_353a25516855_44 e :=
  conflict_iff check_353a25516855_44 e
example : tests check_353a25516855_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第十三条（节选）　国家和本省废止的行政许可，行政机关不得继续实施；
直接禁止行为
-/
def check_2575c7f92102_13 : Rule := ⟨.direct, "国家和本省废止的行政许可，行政机关", "", "继续实施"⟩
theorem rule_2575c7f92102_13 (e : Evidence) :
    review check_2575c7f92102_13 e = .conflict ↔ conflictFacts check_2575c7f92102_13 e :=
  conflict_iff check_2575c7f92102_13 e
example : tests check_2575c7f92102_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第三十五条（节选）　任何单位和个人不得拒绝、阻碍计量监督执法人员依法进行的监督检查；
直接禁止行为
-/
def check_e319d6a5d829_35 : Rule := ⟨.direct, "任何单位和个人", "", "拒绝、阻碍计量监督执法人员依法进行的监督检查"⟩
theorem rule_e319d6a5d829_35 (e : Evidence) :
    review check_e319d6a5d829_35 e = .conflict ↔ conflictFacts check_e319d6a5d829_35 e :=
  conflict_iff check_e319d6a5d829_35 e
example : tests check_e319d6a5d829_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十九条（节选）　禁止转让或者以承包、出租等方式变相转让城市公共汽电车客运线路经营权。
直接禁止行为
-/
def check_58bf283e4050_19 : Rule := ⟨.direct, "", "", "转让或者以承包、出租等方式变相转让城市公共汽电车客运线路经营权"⟩
theorem rule_58bf283e4050_19 (e : Evidence) :
    review check_58bf283e4050_19 e = .conflict ↔ conflictFacts check_58bf283e4050_19 e :=
  conflict_iff check_58bf283e4050_19 e
example : tests check_58bf283e4050_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第八条（节选）　邮政企业不得擅自改变其使用性质。
擅自行为限制
-/
def check_65ee4754b1f2_8 : Rule := ⟨.unilateral, "邮政企业", "擅自", "改变其使用性质"⟩
theorem rule_65ee4754b1f2_8 (e : Evidence) :
    review check_65ee4754b1f2_8 e = .conflict ↔ conflictFacts check_65ee4754b1f2_8 e :=
  conflict_iff check_65ee4754b1f2_8 e
example : tests check_65ee4754b1f2_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十三条（节选）　施工图审查机构对没有信报箱设计或者不符合信报箱设计规范的住宅工程，不得发放施工图审查合格书。
直接禁止行为
-/
def check_65ee4754b1f2_13 : Rule := ⟨.direct, "施工图审查机构对没有信报箱设计或者不符合信报箱设计规范的住宅工程，", "", "发放施工图审查合格书"⟩
theorem rule_65ee4754b1f2_13 (e : Evidence) :
    review check_65ee4754b1f2_13 e = .conflict ↔ conflictFacts check_65ee4754b1f2_13 e :=
  conflict_iff check_65ee4754b1f2_13 e
example : tests check_65ee4754b1f2_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十六条（节选）　任何单位和个人未经许可，不得经营快递业务。
须事先办理手续
-/
def check_65ee4754b1f2_26 : Rule := ⟨.prior .procedure, "任何单位和个人未经许可，", "未经许可", "经营快递业务"⟩
theorem rule_65ee4754b1f2_26 (e : Evidence) :
    review check_65ee4754b1f2_26 e = .conflict ↔ conflictFacts check_65ee4754b1f2_26 e :=
  conflict_iff check_65ee4754b1f2_26 e
example : tests check_65ee4754b1f2_26 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第六条（节选）　稽察特派员依法行使职权受法律保护，任何组织和个人不得拒绝、阻碍稽察特派员依法行使职权。
直接禁止行为
-/
def check_a0af615bae36_6 : Rule := ⟨.direct, "稽察特派员依法行使职权受法律保护，任何组织和个人", "", "拒绝、阻碍稽察特派员依法行使职权"⟩
theorem rule_a0af615bae36_6 (e : Evidence) :
    review check_a0af615bae36_6 e = .conflict ↔ conflictFacts check_a0af615bae36_6 e :=
  conflict_iff check_a0af615bae36_6 e
example : tests check_a0af615bae36_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十二条（节选）　不得派稽察特派员到其曾经管辖、工作过或者其近亲属担任被稽察单位高级管理人员的建设项目单位从事稽察工作。
直接禁止行为
-/
def check_a0af615bae36_12 : Rule := ⟨.direct, "", "", "派稽察特派员到其曾经管辖、工作过或者其近亲属担任被稽察单位高级管理人员的建设项目单位从事稽察工作"⟩
theorem rule_a0af615bae36_12 (e : Evidence) :
    review check_a0af615bae36_12 e = .conflict ↔ conflictFacts check_a0af615bae36_12 e :=
  conflict_iff check_a0af615bae36_12 e
example : tests check_a0af615bae36_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十九条（节选）　禁止挪动、损毁、刻划、涂污长城保护标志及其保护设施。
直接禁止行为
-/
def check_ef59704e481b_29 : Rule := ⟨.direct, "", "", "挪动、损毁、刻划、涂污长城保护标志及其保护设施"⟩
theorem rule_ef59704e481b_29 (e : Evidence) :
    review check_ef59704e481b_29 e = .conflict ↔ conflictFacts check_ef59704e481b_29 e :=
  conflict_iff check_ef59704e481b_29 e
example : tests check_ef59704e481b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十八条（节选）　参观游览区基础设施不得对长城本体、长城文化景观及其周边地形地貌造成破坏。
直接禁止行为
-/
def check_ef59704e481b_38 : Rule := ⟨.direct, "参观游览区基础设施", "", "对长城本体、长城文化景观及其周边地形地貌造成破坏"⟩
theorem rule_ef59704e481b_38 (e : Evidence) :
    review check_ef59704e481b_38 e = .conflict ↔ conflictFacts check_ef59704e481b_38 e :=
  conflict_iff check_ef59704e481b_38 e
example : tests check_ef59704e481b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第二十五条（节选）　非煤矿山企业不得使用国家和本省列入淘汰名录的技术、工艺、设备和材料。
直接禁止行为
-/
def check_7508e01623e8_25 : Rule := ⟨.direct, "非煤矿山企业", "", "使用国家和本省列入淘汰名录的技术、工艺、设备和材料"⟩
theorem rule_7508e01623e8_25 (e : Evidence) :
    review check_7508e01623e8_25 e = .conflict ↔ conflictFacts check_7508e01623e8_25 e :=
  conflict_iff check_7508e01623e8_25 e
example : tests check_7508e01623e8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
