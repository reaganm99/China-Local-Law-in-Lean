import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十七条（节选）　禁止发展高能耗、高污染和高环境风险的产业项目。
直接禁止行为
-/
def check_db4bbb9103b7_17 : Rule := ⟨.direct, "", "", "发展高能耗、高污染和高环境风险的产业项目"⟩
theorem rule_db4bbb9103b7_17 (e : Evidence) :
    review check_db4bbb9103b7_17 e = .conflict ↔ conflictFacts check_db4bbb9103b7_17 e :=
  conflict_iff check_db4bbb9103b7_17 e
example : tests check_db4bbb9103b7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五十四条（节选）　广播、电视、报刊、互联网等媒体不得以宣传中医药知识的名义变相发布中医医疗广告和中药药品广告。
直接禁止行为
-/
def check_b4d0975baf0a_54 : Rule := ⟨.direct, "广播、电视、报刊、互联网等媒体", "", "以宣传中医药知识的名义变相发布中医医疗广告和中药药品广告"⟩
theorem rule_b4d0975baf0a_54 (e : Evidence) :
    review check_b4d0975baf0a_54 e = .conflict ↔ conflictFacts check_b4d0975baf0a_54 e :=
  conflict_iff check_b4d0975baf0a_54 e
example : tests check_b4d0975baf0a_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十六条（节选）　禁止公办学校跨招生范围组织招生。
直接禁止行为
-/
def check_ff0a24b463c4_16 : Rule := ⟨.direct, "", "", "公办学校跨招生范围组织招生"⟩
theorem rule_ff0a24b463c4_16 (e : Evidence) :
    review check_ff0a24b463c4_16 e = .conflict ↔ conflictFacts check_ff0a24b463c4_16 e :=
  conflict_iff check_ff0a24b463c4_16 e
example : tests check_ff0a24b463c4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十六条（节选）　禁止任何组织或者个人利用适龄儿童、少年特别是残疾的适龄儿童、少年卖艺、乞讨。
直接禁止行为
-/
def check_ff0a24b463c4_26 : Rule := ⟨.direct, "", "", "任何组织或者个人利用适龄儿童、少年特别是残疾的适龄儿童、少年卖艺、乞讨"⟩
theorem rule_ff0a24b463c4_26 (e : Evidence) :
    review check_ff0a24b463c4_26 e = .conflict ↔ conflictFacts check_ff0a24b463c4_26 e :=
  conflict_iff check_ff0a24b463c4_26 e
example : tests check_ff0a24b463c4_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十一条（节选）　县级以上人民政府不得因上级财政增加转移支付而减少本级财政对义务教育经费的投入。
直接禁止行为
-/
def check_ff0a24b463c4_51 : Rule := ⟨.direct, "县级以上人民政府", "", "因上级财政增加转移支付而减少本级财政对义务教育经费的投入"⟩
theorem rule_ff0a24b463c4_51 (e : Evidence) :
    review check_ff0a24b463c4_51 e = .conflict ↔ conflictFacts check_ff0a24b463c4_51 e :=
  conflict_iff check_ff0a24b463c4_51 e
example : tests check_ff0a24b463c4_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第三十二条（节选）　禁止非法买卖宅基地。
直接禁止行为
-/
def check_e980e999d395_32 : Rule := ⟨.direct, "", "", "非法买卖宅基地"⟩
theorem rule_e980e999d395_32 (e : Evidence) :
    review check_e980e999d395_32 e = .conflict ↔ conflictFacts check_e980e999d395_32 e :=
  conflict_iff check_e980e999d395_32 e
example : tests check_e980e999d395_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第八条（节选）　乡镇人民代表大会主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_520d7301fdcd_8 : Rule := ⟨.direct, "乡镇人民代表大会主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_520d7301fdcd_8 (e : Evidence) :
    review check_520d7301fdcd_8 e = .conflict ↔ conflictFacts check_520d7301fdcd_8 e :=
  conflict_iff check_520d7301fdcd_8 e
example : tests check_520d7301fdcd_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十八条（节选）　不得在会议期间和参加履职活动时从事商业活动；
直接禁止行为
-/
def check_520d7301fdcd_18 : Rule := ⟨.direct, "", "", "在会议期间和参加履职活动时从事商业活动"⟩
theorem rule_520d7301fdcd_18 (e : Evidence) :
    review check_520d7301fdcd_18 e = .conflict ↔ conflictFacts check_520d7301fdcd_18 e :=
  conflict_iff check_520d7301fdcd_18 e
example : tests check_520d7301fdcd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十二条（节选）　禁止在交通建设中转包或者违法分包。
直接禁止行为
-/
def check_23f9fa0dddb8_12 : Rule := ⟨.direct, "", "", "在交通建设中转包或者违法分包"⟩
theorem rule_23f9fa0dddb8_12 (e : Evidence) :
    review check_23f9fa0dddb8_12 e = .conflict ↔ conflictFacts check_23f9fa0dddb8_12 e :=
  conflict_iff check_23f9fa0dddb8_12 e
example : tests check_23f9fa0dddb8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第四条（节选）　任何组织和个人不得强迫、欺骗或者利诱他人捐献人体器官；
直接禁止行为
-/
def check_f66958f37e39_4 : Rule := ⟨.direct, "任何组织和个人", "", "强迫、欺骗或者利诱他人捐献人体器官"⟩
theorem rule_f66958f37e39_4 (e : Evidence) :
    review check_f66958f37e39_4 e = .conflict ↔ conflictFacts check_f66958f37e39_4 e :=
  conflict_iff check_f66958f37e39_4 e
example : tests check_f66958f37e39_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十二条（节选）　从事人体器官捐献工作的单位和个人不得泄露或者不正当使用人体器官捐受双方的个人信息和资料。
直接禁止行为
-/
def check_f66958f37e39_22 : Rule := ⟨.direct, "从事人体器官捐献工作的单位和个人", "", "泄露或者不正当使用人体器官捐受双方的个人信息和资料"⟩
theorem rule_f66958f37e39_22 (e : Evidence) :
    review check_f66958f37e39_22 e = .conflict ↔ conflictFacts check_f66958f37e39_22 e :=
  conflict_iff check_f66958f37e39_22 e
example : tests check_f66958f37e39_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十条（节选）　具有竞争关系的经营者之间、经营者与交易相对人之间不得达成价格垄断协议。
直接禁止行为
-/
def check_6de1381e0511_10 : Rule := ⟨.direct, "具有竞争关系的经营者之间、经营者与交易相对人之间", "", "达成价格垄断协议"⟩
theorem rule_6de1381e0511_10 (e : Evidence) :
    review check_6de1381e0511_10 e = .conflict ↔ conflictFacts check_6de1381e0511_10 e :=
  conflict_iff check_6de1381e0511_10 e
example : tests check_6de1381e0511_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三十二条（节选）　反垄断调查和价格监督检查人员不得泄露反垄断调查和价格监督检查中知悉的当事人的商业秘密和个人隐私。
直接禁止行为
-/
def check_6de1381e0511_32 : Rule := ⟨.direct, "反垄断调查和价格监督检查人员", "", "泄露反垄断调查和价格监督检查中知悉的当事人的商业秘密和个人隐私"⟩
theorem rule_6de1381e0511_32 (e : Evidence) :
    review check_6de1381e0511_32 e = .conflict ↔ conflictFacts check_6de1381e0511_32 e :=
  conflict_iff check_6de1381e0511_32 e
example : tests check_6de1381e0511_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四条（节选）　企业职工依法享有参加和组织工会的权利，任何组织和个人不得以职工户籍、就业形式、就业期限等理由阻挠和限制。
直接禁止行为
-/
def check_a5e0560f81e7_4 : Rule := ⟨.direct, "企业职工依法享有参加和组织工会的权利，任何组织和个人", "", "以职工户籍、就业形式、就业期限等理由阻挠和限制"⟩
theorem rule_a5e0560f81e7_4 (e : Evidence) :
    review check_a5e0560f81e7_4 e = .conflict ↔ conflictFacts check_a5e0560f81e7_4 e :=
  conflict_iff check_a5e0560f81e7_4 e
example : tests check_a5e0560f81e7_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十七条（节选）　工会经费、会费不得用于非工会活动。
直接禁止行为
-/
def check_a5e0560f81e7_37 : Rule := ⟨.direct, "工会经费、会费", "", "用于非工会活动"⟩
theorem rule_a5e0560f81e7_37 (e : Evidence) :
    review check_a5e0560f81e7_37 e = .conflict ↔ conflictFacts check_a5e0560f81e7_37 e :=
  conflict_iff check_a5e0560f81e7_37 e
example : tests check_a5e0560f81e7_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十一条（节选）　职工代表依法行使职权，任何组织和个人不得压制、阻挠和打击报复。
直接禁止行为
-/
def check_b9e68fa0a43b_11 : Rule := ⟨.direct, "职工代表依法行使职权，任何组织和个人", "", "压制、阻挠和打击报复"⟩
theorem rule_b9e68fa0a43b_11 (e : Evidence) :
    review check_b9e68fa0a43b_11 e = .conflict ↔ conflictFacts check_b9e68fa0a43b_11 e :=
  conflict_iff check_b9e68fa0a43b_11 e
example : tests check_b9e68fa0a43b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十条（节选）　不得以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他形式违法变相设定或者实施行政许可。
直接禁止行为
-/
def check_fccf89162cd6_10 : Rule := ⟨.direct, "", "", "以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他形式违法变相设定或者实施行政许可"⟩
theorem rule_fccf89162cd6_10 (e : Evidence) :
    review check_fccf89162cd6_10 e = .conflict ↔ conflictFacts check_fccf89162cd6_10 e :=
  conflict_iff check_fccf89162cd6_10 e
example : tests check_fccf89162cd6_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十四条（节选）　国家机关、事业单位、社会团体不得违反合同约定拖欠市场主体的货物、工程、服务等账款。
直接禁止行为
-/
def check_fccf89162cd6_14 : Rule := ⟨.direct, "国家机关、事业单位、社会团体", "", "违反合同约定拖欠市场主体的货物、工程、服务等账款"⟩
theorem rule_fccf89162cd6_14 (e : Evidence) :
    review check_fccf89162cd6_14 e = .conflict ↔ conflictFacts check_fccf89162cd6_14 e :=
  conflict_iff check_fccf89162cd6_14 e
example : tests check_fccf89162cd6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十四条（节选）　禁止违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等强制措施。
直接禁止行为
-/
def check_fccf89162cd6_44 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等强制措施"⟩
theorem rule_fccf89162cd6_44 (e : Evidence) :
    review check_fccf89162cd6_44 e = .conflict ↔ conflictFacts check_fccf89162cd6_44 e :=
  conflict_iff check_fccf89162cd6_44 e
example : tests check_fccf89162cd6_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十条（节选）　依法慎用财产性强制措施，不得超权限、超标准、超范围查封、扣押、冻结。
直接禁止行为
-/
def check_fccf89162cd6_50 : Rule := ⟨.direct, "依法慎用财产性强制措施，", "", "超权限、超标准、超范围查封、扣押、冻结"⟩
theorem rule_fccf89162cd6_50 (e : Evidence) :
    review check_fccf89162cd6_50 e = .conflict ↔ conflictFacts check_fccf89162cd6_50 e :=
  conflict_iff check_fccf89162cd6_50 e
example : tests check_fccf89162cd6_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十七条（节选）　不得散布、传播违法信息；
直接禁止行为
-/
def check_fc111b2819ed_37 : Rule := ⟨.direct, "", "", "散布、传播违法信息"⟩
theorem rule_fc111b2819ed_37 (e : Evidence) :
    review check_fc111b2819ed_37 e = .conflict ↔ conflictFacts check_fc111b2819ed_37 e :=
  conflict_iff check_fc111b2819ed_37 e
example : tests check_fc111b2819ed_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十六条（节选）　超过公路、公路桥梁和公路隧道限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁和公路隧道行驶。
直接禁止行为
-/
def check_90ef4a6a5fc5_26 : Rule := ⟨.direct, "超过公路、公路桥梁和公路隧道限载、限高、限宽、限长标准的车辆，", "", "在公路、公路桥梁和公路隧道行驶"⟩
theorem rule_90ef4a6a5fc5_26 (e : Evidence) :
    review check_90ef4a6a5fc5_26 e = .conflict ↔ conflictFacts check_90ef4a6a5fc5_26 e :=
  conflict_iff check_90ef4a6a5fc5_26 e
example : tests check_90ef4a6a5fc5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第八条（节选）　禁止伪造、变造、转让和超期使用农业机械推广鉴定证书和标志。
直接禁止行为
-/
def check_8b7b746f2e6a_8 : Rule := ⟨.direct, "", "", "伪造、变造、转让和超期使用农业机械推广鉴定证书和标志"⟩
theorem rule_8b7b746f2e6a_8 (e : Evidence) :
    review check_8b7b746f2e6a_8 e = .conflict ↔ conflictFacts check_8b7b746f2e6a_8 e :=
  conflict_iff check_8b7b746f2e6a_8 e
example : tests check_8b7b746f2e6a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十六条（节选）　农业（农业机械）主管部门及其所属的农机监理机构，不得参与举办拖拉机驾驶培训学校、驾驶培训班。
直接禁止行为
-/
def check_8b7b746f2e6a_26 : Rule := ⟨.direct, "农业（农业机械）主管部门及其所属的农机监理机构，", "", "参与举办拖拉机驾驶培训学校、驾驶培训班"⟩
theorem rule_8b7b746f2e6a_26 (e : Evidence) :
    review check_8b7b746f2e6a_26 e = .conflict ↔ conflictFacts check_8b7b746f2e6a_26 e :=
  conflict_iff check_8b7b746f2e6a_26 e
example : tests check_8b7b746f2e6a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十八条（节选）　农业投入品经营者不得经营没有生产许可文号、登记证号、备案号或者其他不符合规定的农业投入品。
直接禁止行为
-/
def check_c543ab12af9d_18 : Rule := ⟨.direct, "农业投入品经营者", "", "经营没有生产许可文号、登记证号、备案号或者其他不符合规定的农业投入品"⟩
theorem rule_c543ab12af9d_18 (e : Evidence) :
    review check_c543ab12af9d_18 e = .conflict ↔ conflictFacts check_c543ab12af9d_18 e :=
  conflict_iff check_c543ab12af9d_18 e
example : tests check_c543ab12af9d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十二条（节选）　禁止利用网络经营限制使用的农药。
直接禁止行为
-/
def check_c543ab12af9d_22 : Rule := ⟨.direct, "", "", "利用网络经营限制使用的农药"⟩
theorem rule_c543ab12af9d_22 (e : Evidence) :
    review check_c543ab12af9d_22 e = .conflict ↔ conflictFacts check_c543ab12af9d_22 e :=
  conflict_iff check_c543ab12af9d_22 e
example : tests check_c543ab12af9d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第四十五条（节选）　样品由抽样单位向被抽查人购买，不得向被抽查人收取费用。
直接禁止行为
-/
def check_c543ab12af9d_45 : Rule := ⟨.direct, "样品由抽样单位向被抽查人购买，", "", "向被抽查人收取费用"⟩
theorem rule_c543ab12af9d_45 (e : Evidence) :
    review check_c543ab12af9d_45 e = .conflict ↔ conflictFacts check_c543ab12af9d_45 e :=
  conflict_iff check_c543ab12af9d_45 e
example : tests check_c543ab12af9d_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第七条（节选）　禁止任何单位和个人在农村公路上非法设卡收费、罚款和拦截车辆。
直接禁止行为
-/
def check_d1ff492bedb4_7 : Rule := ⟨.direct, "", "", "任何单位和个人在农村公路上非法设卡收费、罚款和拦截车辆"⟩
theorem rule_d1ff492bedb4_7 (e : Evidence) :
    review check_d1ff492bedb4_7 e = .conflict ↔ conflictFacts check_d1ff492bedb4_7 e :=
  conflict_iff check_d1ff492bedb4_7 e
example : tests check_d1ff492bedb4_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二十七条（节选）　任何单位不得聘用未获得相应资格证书的人员从事农村可再生能源工程施工、设备安装以及维修服务。
直接禁止行为
-/
def check_93db01053232_27 : Rule := ⟨.direct, "任何单位", "", "聘用未获得相应资格证书的人员从事农村可再生能源工程施工、设备安装以及维修服务"⟩
theorem rule_93db01053232_27 (e : Evidence) :
    review check_93db01053232_27 e = .conflict ↔ conflictFacts check_93db01053232_27 e :=
  conflict_iff check_93db01053232_27 e
example : tests check_93db01053232_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十二条（节选）　承包方自愿交回承包地的，在剩余承包期内不得再要求承包土地。
直接禁止行为
-/
def check_5f82e110aae9_12 : Rule := ⟨.direct, "承包方自愿交回承包地的，在剩余承包期内", "", "再要求承包土地"⟩
theorem rule_5f82e110aae9_12 (e : Evidence) :
    review check_5f82e110aae9_12 e = .conflict ↔ conflictFacts check_5f82e110aae9_12 e :=
  conflict_iff check_5f82e110aae9_12 e
example : tests check_5f82e110aae9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第四条（节选）　禁止任何组织或个人平调、截留、挪用、侵占、哄抢、私分、破坏或者非法查封、扣押、冻结、没收、转让、抵押农村集体资产。
直接禁止行为
-/
def check_bf2ee9bb75b2_4 : Rule := ⟨.direct, "", "", "任何组织或个人平调、截留、挪用、侵占、哄抢、私分、破坏或者非法查封、扣押、冻结、没收、转让、抵押农村集体资产"⟩
theorem rule_bf2ee9bb75b2_4 (e : Evidence) :
    review check_bf2ee9bb75b2_4 e = .conflict ↔ conflictFacts check_bf2ee9bb75b2_4 e :=
  conflict_iff check_bf2ee9bb75b2_4 e
example : tests check_bf2ee9bb75b2_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第八条（节选）　每人每年承担的出资出劳数额不得突破省人民政府规定的上限控制标准。
直接禁止行为
-/
def check_b9f8042eab38_8 : Rule := ⟨.direct, "每人每年承担的出资出劳数额", "", "突破省人民政府规定的上限控制标准"⟩
theorem rule_b9f8042eab38_8 (e : Evidence) :
    review check_b9f8042eab38_8 e = .conflict ↔ conflictFacts check_b9f8042eab38_8 e :=
  conflict_iff check_b9f8042eab38_8 e
example : tests check_b9f8042eab38_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十七条（节选）　禁止将涉农的政府公益性服务由无偿变为有偿服务；
直接禁止行为
-/
def check_b9f8042eab38_17 : Rule := ⟨.direct, "", "", "将涉农的政府公益性服务由无偿变为有偿服务"⟩
theorem rule_b9f8042eab38_17 (e : Evidence) :
    review check_b9f8042eab38_17 e = .conflict ↔ conflictFacts check_b9f8042eab38_17 e :=
  conflict_iff check_b9f8042eab38_17 e
example : tests check_b9f8042eab38_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十条（节选）　禁止任何部门和单位向学校或者学生强行摊派各种集资款和其他费用、强行推销各种商品。
直接禁止行为
-/
def check_b9f8042eab38_20 : Rule := ⟨.direct, "", "", "任何部门和单位向学校或者学生强行摊派各种集资款和其他费用、强行推销各种商品"⟩
theorem rule_b9f8042eab38_20 (e : Evidence) :
    review check_b9f8042eab38_20 e = .conflict ↔ conflictFacts check_b9f8042eab38_20 e :=
  conflict_iff check_b9f8042eab38_20 e
example : tests check_b9f8042eab38_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十三条（节选）　政府提供给农民、村集体经济组织以及农民专业合作经济组织的各种补贴、补偿、专项投资、扶贫款、救灾救济款以及财政转移支付资金，任何单位和个人不得截留、抵扣、挪用、拖欠、私分和侵占。
直接禁止行为
-/
def check_b9f8042eab38_23 : Rule := ⟨.direct, "政府提供给农民、村集体经济组织以及农民专业合作经济组织的各种补贴、补偿、专项投资、扶贫款、救灾救济款以及财政转移支付资金，任何单位和个人", "", "截留、抵扣、挪用、拖欠、私分和侵占"⟩
theorem rule_b9f8042eab38_23 (e : Evidence) :
    review check_b9f8042eab38_23 e = .conflict ↔ conflictFacts check_b9f8042eab38_23 e :=
  conflict_iff check_b9f8042eab38_23 e
example : tests check_b9f8042eab38_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十条（节选）　禁止堵塞安全通道。
直接禁止行为
-/
def check_65e679f0a48d_20 : Rule := ⟨.direct, "", "", "堵塞安全通道"⟩
theorem rule_65e679f0a48d_20 (e : Evidence) :
    review check_65e679f0a48d_20 e = .conflict ↔ conflictFacts check_65e679f0a48d_20 e :=
  conflict_iff check_65e679f0a48d_20 e
example : tests check_65e679f0a48d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三条（节选）　没有法律法规的依据，不得减损华侨的权利或者增加华侨的义务。
直接禁止行为
-/
def check_e4b29cf23f13_3 : Rule := ⟨.direct, "没有法律法规的依据，", "", "减损华侨的权利或者增加华侨的义务"⟩
theorem rule_e4b29cf23f13_3 (e : Evidence) :
    review check_e4b29cf23f13_3 e = .conflict ↔ conflictFacts check_e4b29cf23f13_3 e :=
  conflict_iff check_e4b29cf23f13_3 e
example : tests check_e4b29cf23f13_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十一条（节选）　华侨在本省的投资和投资收益受法律保护，任何组织和个人不得损害、侵占。
直接禁止行为
-/
def check_e4b29cf23f13_21 : Rule := ⟨.direct, "华侨在本省的投资和投资收益受法律保护，任何组织和个人", "", "损害、侵占"⟩
theorem rule_e4b29cf23f13_21 (e : Evidence) :
    review check_e4b29cf23f13_21 e = .conflict ↔ conflictFacts check_e4b29cf23f13_21 e :=
  conflict_iff check_e4b29cf23f13_21 e
example : tests check_e4b29cf23f13_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十三条（节选）　华侨投资企业依法享有自主经营权，任何组织和个人不得干预和侵犯。
直接禁止行为
-/
def check_e4b29cf23f13_23 : Rule := ⟨.direct, "华侨投资企业依法享有自主经营权，任何组织和个人", "", "干预和侵犯"⟩
theorem rule_e4b29cf23f13_23 (e : Evidence) :
    review check_e4b29cf23f13_23 e = .conflict ↔ conflictFacts check_e4b29cf23f13_23 e :=
  conflict_iff check_e4b29cf23f13_23 e
example : tests check_e4b29cf23f13_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十二条（节选）　公民参加县乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_1baae04b3e56_32 : Rule := ⟨.direct, "公民参加县乡两级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_1baae04b3e56_32 (e : Evidence) :
    review check_1baae04b3e56_32 e = .conflict ↔ conflictFacts check_1baae04b3e56_32 e :=
  conflict_iff check_1baae04b3e56_32 e
example : tests check_1baae04b3e56_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十二条（节选）　代表候选人及与其有夫妻关系、直系血亲关系和三代以内旁系血亲关系的人不得担任监票人、计票人和流动票箱工作人员。
直接禁止行为
-/
def check_1baae04b3e56_42 : Rule := ⟨.direct, "代表候选人及与其有夫妻关系、直系血亲关系和三代以内旁系血亲关系的人", "", "担任监票人、计票人和流动票箱工作人员"⟩
theorem rule_1baae04b3e56_42 (e : Evidence) :
    review check_1baae04b3e56_42 e = .conflict ↔ conflictFacts check_1baae04b3e56_42 e :=
  conflict_iff check_1baae04b3e56_42 e
example : tests check_1baae04b3e56_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十七条（节选）　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。
直接禁止行为
-/
def check_1baae04b3e56_47 : Rule := ⟨.direct, "公民", "", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表"⟩
theorem rule_1baae04b3e56_47 (e : Evidence) :
    review check_1baae04b3e56_47 e = .conflict ↔ conflictFacts check_1baae04b3e56_47 e :=
  conflict_iff check_1baae04b3e56_47 e
example : tests check_1baae04b3e56_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第十九条（节选）　司法鉴定人不得同时在两个以上司法鉴定机构中从事司法鉴定业务。
直接禁止行为
-/
def check_8d9affa2c75a_19 : Rule := ⟨.direct, "司法鉴定人", "", "同时在两个以上司法鉴定机构中从事司法鉴定业务"⟩
theorem rule_8d9affa2c75a_19 (e : Evidence) :
    review check_8d9affa2c75a_19 e = .conflict ↔ conflictFacts check_8d9affa2c75a_19 e :=
  conflict_iff check_8d9affa2c75a_19 e
example : tests check_8d9affa2c75a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第八条（节选）　人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_6d0701d9bc1f_8 : Rule := ⟨.direct, "人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_6d0701d9bc1f_8 (e : Evidence) :
    review check_6d0701d9bc1f_8 e = .conflict ↔ conflictFacts check_6d0701d9bc1f_8 e :=
  conflict_iff check_6d0701d9bc1f_8 e
example : tests check_6d0701d9bc1f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十二条（节选）　环境影响评价文件未经批准，不得开工建设。
须事先取得批准
-/
def check_b306c911ce54_22 : Rule := ⟨.prior .approval, "环境影响评价文件未经批准，", "未经批准", "开工建设"⟩
theorem rule_b306c911ce54_22 (e : Evidence) :
    review check_b306c911ce54_22 e = .conflict ↔ conflictFacts check_b306c911ce54_22 e :=
  conflict_iff check_b306c911ce54_22 e
example : tests check_b306c911ce54_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十三条（节选）　开展土壤污染控制或者修复活动不得对土壤及其周边环境造成新的污染。
直接禁止行为
-/
def check_b306c911ce54_33 : Rule := ⟨.direct, "开展土壤污染控制或者修复活动", "", "对土壤及其周边环境造成新的污染"⟩
theorem rule_b306c911ce54_33 (e : Evidence) :
    review check_b306c911ce54_33 e = .conflict ↔ conflictFacts check_b306c911ce54_33 e :=
  conflict_iff check_b306c911ce54_33 e
example : tests check_b306c911ce54_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第八条（节选）　非地方金融组织在名称和经营范围中，不得擅自使用含有相关地方金融业务字样或者可能造成公众误解的近似字样。
擅自行为限制
-/
def check_4f44de9d7fdf_8 : Rule := ⟨.unilateral, "非地方金融组织在名称和经营范围中，", "擅自", "使用含有相关地方金融业务字样或者可能造成公众误解的近似字样"⟩
theorem rule_4f44de9d7fdf_8 (e : Evidence) :
    review check_4f44de9d7fdf_8 e = .conflict ↔ conflictFacts check_4f44de9d7fdf_8 e :=
  conflict_iff check_4f44de9d7fdf_8 e
example : tests check_4f44de9d7fdf_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第十五条（节选）　禁止任何单位或者个人非法进入他人依法取得的探矿权的勘查作业区内进行勘查、开采活动和妨碍、干扰正常勘查作业活动。
直接禁止行为
-/
def check_f9b96ddbc9d3_15 : Rule := ⟨.direct, "", "", "任何单位或者个人非法进入他人依法取得的探矿权的勘查作业区内进行勘查、开采活动和妨碍、干扰正常勘查作业活动"⟩
theorem rule_f9b96ddbc9d3_15 (e : Evidence) :
    review check_f9b96ddbc9d3_15 e = .conflict ↔ conflictFacts check_f9b96ddbc9d3_15 e :=
  conflict_iff check_f9b96ddbc9d3_15 e
example : tests check_f9b96ddbc9d3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十条（节选）　城市主要街道两侧的建筑物和重点地区的临街建筑物的屋顶、阳台外和窗外不得吊挂、晾晒、堆放影响市容的物品或者搭建构筑物。
直接禁止行为
-/
def check_9cd7a1ce2d4c_10 : Rule := ⟨.direct, "城市主要街道两侧的建筑物和重点地区的临街建筑物的屋顶、阳台外和窗外", "", "吊挂、晾晒、堆放影响市容的物品或者搭建构筑物"⟩
theorem rule_9cd7a1ce2d4c_10 (e : Evidence) :
    review check_9cd7a1ce2d4c_10 e = .conflict ↔ conflictFacts check_9cd7a1ce2d4c_10 e :=
  conflict_iff check_9cd7a1ce2d4c_10 e
example : tests check_9cd7a1ce2d4c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二十五条（节选）　禁止在设区的市（自治州）、县（市、区）人民政府所在地的城区内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜。
直接禁止行为
-/
def check_9cd7a1ce2d4c_25 : Rule := ⟨.direct, "", "", "在设区的市（自治州）、县（市、区）人民政府所在地的城区内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜"⟩
theorem rule_9cd7a1ce2d4c_25 (e : Evidence) :
    review check_9cd7a1ce2d4c_25 e = .conflict ↔ conflictFacts check_9cd7a1ce2d4c_25 e :=
  conflict_iff check_9cd7a1ce2d4c_25 e
example : tests check_9cd7a1ce2d4c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十条（节选）　禁止无资质、不符合资质要求的单位从事供水工程勘察、设计、施工、监理活动。
直接禁止行为
-/
def check_8d89cff50cae_10 : Rule := ⟨.direct, "", "", "无资质、不符合资质要求的单位从事供水工程勘察、设计、施工、监理活动"⟩
theorem rule_8d89cff50cae_10 (e : Evidence) :
    review check_8d89cff50cae_10 e = .conflict ↔ conflictFacts check_8d89cff50cae_10 e :=
  conflict_iff check_8d89cff50cae_10 e
example : tests check_8d89cff50cae_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十四条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_8d89cff50cae_14 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_8d89cff50cae_14 (e : Evidence) :
    review check_8d89cff50cae_14 e = .conflict ↔ conflictFacts check_8d89cff50cae_14 e :=
  conflict_iff check_8d89cff50cae_14 e
example : tests check_8d89cff50cae_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十条（节选）　禁止使用国家明令淘汰的工艺、设备和器具。
直接禁止行为
-/
def check_8d89cff50cae_40 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的工艺、设备和器具"⟩
theorem rule_8d89cff50cae_40 (e : Evidence) :
    review check_8d89cff50cae_40 e = .conflict ↔ conflictFacts check_8d89cff50cae_40 e :=
  conflict_iff check_8d89cff50cae_40 e
example : tests check_8d89cff50cae_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十五条（节选）　禁止无排污许可证或者不按照排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_5be3f7717b57_15 : Rule := ⟨.direct, "", "", "无排污许可证或者不按照排污许可证的规定排放大气污染物"⟩
theorem rule_5be3f7717b57_15 (e : Evidence) :
    review check_5be3f7717b57_15 e = .conflict ↔ conflictFacts check_5be3f7717b57_15 e :=
  conflict_iff check_5be3f7717b57_15 e
example : tests check_5be3f7717b57_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第二十九条（节选）　禁止新建不符合国家和本省产业政策以及大气污染防治要求的燃煤发电项目。
直接禁止行为
-/
def check_5be3f7717b57_29 : Rule := ⟨.direct, "", "", "新建不符合国家和本省产业政策以及大气污染防治要求的燃煤发电项目"⟩
theorem rule_5be3f7717b57_29 (e : Evidence) :
    review check_5be3f7717b57_29 e = .conflict ↔ conflictFacts check_5be3f7717b57_29 e :=
  conflict_iff check_5be3f7717b57_29 e
example : tests check_5be3f7717b57_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十一条（节选）　在集中供热管网覆盖区域，禁止新建、改建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_5be3f7717b57_31 : Rule := ⟨.direct, "在集中供热管网覆盖区域，", "", "新建、改建、扩建分散燃煤供热锅炉"⟩
theorem rule_5be3f7717b57_31 (e : Evidence) :
    review check_5be3f7717b57_31 e = .conflict ↔ conflictFacts check_5be3f7717b57_31 e :=
  conflict_iff check_5be3f7717b57_31 e
example : tests check_5be3f7717b57_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十四条（节选）　在本省行驶的机动车船不得排放明显可见黑烟。
直接禁止行为
-/
def check_5be3f7717b57_44 : Rule := ⟨.direct, "在本省行驶的机动车船", "", "排放明显可见黑烟"⟩
theorem rule_5be3f7717b57_44 (e : Evidence) :
    review check_5be3f7717b57_44 e = .conflict ↔ conflictFacts check_5be3f7717b57_44 e :=
  conflict_iff check_5be3f7717b57_44 e
example : tests check_5be3f7717b57_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六十三条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_5be3f7717b57_63 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_5be3f7717b57_63 (e : Evidence) :
    review check_5be3f7717b57_63 e = .conflict ↔ conflictFacts check_5be3f7717b57_63 e :=
  conflict_iff check_5be3f7717b57_63 e
example : tests check_5be3f7717b57_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十八条（节选）　宗教活动不得影响社会秩序、工作秩序、教学秩序、生活秩序。
直接禁止行为
-/
def check_eb60720ae008_38 : Rule := ⟨.direct, "宗教活动", "", "影响社会秩序、工作秩序、教学秩序、生活秩序"⟩
theorem rule_eb60720ae008_38 (e : Evidence) :
    review check_eb60720ae008_38 e = .conflict ↔ conflictFacts check_eb60720ae008_38 e :=
  conflict_iff check_eb60720ae008_38 e
example : tests check_eb60720ae008_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十九条（节选）　非宗教团体、非宗教院校、非宗教活动场所不得组织公民出境参加宗教方面的培训、会议、活动等。
直接禁止行为
-/
def check_eb60720ae008_39 : Rule := ⟨.direct, "非宗教团体、非宗教院校、非宗教活动场所", "", "组织公民出境参加宗教方面的培训、会议、活动等"⟩
theorem rule_eb60720ae008_39 (e : Evidence) :
    review check_eb60720ae008_39 e = .conflict ↔ conflictFacts check_eb60720ae008_39 e :=
  conflict_iff check_eb60720ae008_39 e
example : tests check_eb60720ae008_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十一条（节选）　产品质量监督抽查和日常监督检查，不得向被检查者收取检验费。
直接禁止行为
-/
def check_eb8144c73feb_11 : Rule := ⟨.direct, "产品质量监督抽查和日常监督检查，", "", "向被检查者收取检验费"⟩
theorem rule_eb8144c73feb_11 (e : Evidence) :
    review check_eb8144c73feb_11 e = .conflict ↔ conflictFacts check_eb8144c73feb_11 e :=
  conflict_iff check_eb8144c73feb_11 e
example : tests check_eb8144c73feb_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十条（节选）　不得用处理品生产和组装用于销售的产品。
直接禁止行为
-/
def check_eb8144c73feb_20 : Rule := ⟨.direct, "", "", "用处理品生产和组装用于销售的产品"⟩
theorem rule_eb8144c73feb_20 (e : Evidence) :
    review check_eb8144c73feb_20 e = .conflict ↔ conflictFacts check_eb8144c73feb_20 e :=
  conflict_iff check_eb8144c73feb_20 e
example : tests check_eb8144c73feb_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十三条（节选）　生产者、销售者不得伪造、篡改检验数据和检验结论及其他产品的质量证明材料。
直接禁止行为
-/
def check_eb8144c73feb_23 : Rule := ⟨.direct, "生产者、销售者", "", "伪造、篡改检验数据和检验结论及其他产品的质量证明材料"⟩
theorem rule_eb8144c73feb_23 (e : Evidence) :
    review check_eb8144c73feb_23 e = .conflict ↔ conflictFacts check_eb8144c73feb_23 e :=
  conflict_iff check_eb8144c73feb_23 e
example : tests check_eb8144c73feb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第三条（节选）　台湾同胞的投资、投资收益和其他合法权益受法律保护，任何机关、单位或者个人不得侵占、损害。
直接禁止行为
-/
def check_fad502b8d07c_3 : Rule := ⟨.direct, "台湾同胞的投资、投资收益和其他合法权益受法律保护，任何机关、单位或者个人", "", "侵占、损害"⟩
theorem rule_fad502b8d07c_3 (e : Evidence) :
    review check_fad502b8d07c_3 e = .conflict ↔ conflictFacts check_fad502b8d07c_3 e :=
  conflict_iff check_fad502b8d07c_3 e
example : tests check_fad502b8d07c_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十二条（节选）　企业名称牌匾不得单独使用外国文字。
直接禁止行为
-/
def check_bedfb3cb109e_12 : Rule := ⟨.direct, "企业名称牌匾", "", "单独使用外国文字"⟩
theorem rule_bedfb3cb109e_12 (e : Evidence) :
    review check_bedfb3cb109e_12 e = .conflict ↔ conflictFacts check_bedfb3cb109e_12 e :=
  conflict_iff check_bedfb3cb109e_12 e
example : tests check_bedfb3cb109e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十三条（节选）　使用成语、词语不得滥用谐音字；
直接禁止行为
-/
def check_bedfb3cb109e_13 : Rule := ⟨.direct, "使用成语、词语", "", "滥用谐音字"⟩
theorem rule_bedfb3cb109e_13 (e : Evidence) :
    review check_bedfb3cb109e_13 e = .conflict ↔ conflictFacts check_bedfb3cb109e_13 e :=
  conflict_iff check_bedfb3cb109e_13 e
example : tests check_bedfb3cb109e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十一条（节选）　禁止对妇女实施家庭暴力。
直接禁止行为
-/
def check_404c86af48be_51 : Rule := ⟨.direct, "", "", "对妇女实施家庭暴力"⟩
theorem rule_404c86af48be_51 (e : Evidence) :
    review check_404c86af48be_51 e = .conflict ↔ conflictFacts check_404c86af48be_51 e :=
  conflict_iff check_404c86af48be_51 e
example : tests check_404c86af48be_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十八条（节选）　各级人民政府以及用人单位为工会提供的不动产以及工会所有的财产和经费，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_6d2ca807370c_38 : Rule := ⟨.direct, "各级人民政府以及用人单位为工会提供的不动产以及工会所有的财产和经费，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_6d2ca807370c_38 (e : Evidence) :
    review check_6d2ca807370c_38 e = .conflict ↔ conflictFacts check_6d2ca807370c_38 e :=
  conflict_iff check_6d2ca807370c_38 e
example : tests check_6d2ca807370c_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十条（节选）　大众传播媒介不得以新闻报道、调查采访的形式发布广告。
直接禁止行为
-/
def check_926344260f0c_10 : Rule := ⟨.direct, "大众传播媒介", "", "以新闻报道、调查采访的形式发布广告"⟩
theorem rule_926344260f0c_10 (e : Evidence) :
    review check_926344260f0c_10 e = .conflict ↔ conflictFacts check_926344260f0c_10 e :=
  conflict_iff check_926344260f0c_10 e
example : tests check_926344260f0c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十八条（节选）　张贴印刷品广告应在市场监督管理部门确定的范围、地点进行，不得损害市容市貌。
直接禁止行为
-/
def check_926344260f0c_18 : Rule := ⟨.direct, "张贴印刷品广告应在市场监督管理部门确定的范围、地点进行，", "", "损害市容市貌"⟩
theorem rule_926344260f0c_18 (e : Evidence) :
    review check_926344260f0c_18 e = .conflict ↔ conflictFacts check_926344260f0c_18 e :=
  conflict_iff check_926344260f0c_18 e
example : tests check_926344260f0c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十三条（节选）　教师要尊重学生人格，不得侮辱、体罚或变相体罚学生；
直接禁止行为
-/
def check_db3efb96d407_33 : Rule := ⟨.direct, "教师要尊重学生人格，", "", "侮辱、体罚或变相体罚学生"⟩
theorem rule_db3efb96d407_33 (e : Evidence) :
    review check_db3efb96d407_33 e = .conflict ↔ conflictFacts check_db3efb96d407_33 e :=
  conflict_iff check_db3efb96d407_33 e
example : tests check_db3efb96d407_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十三条（节选）　国有不可移动文物不得转让、抵押。
直接禁止行为
-/
def check_803b2cd5f430_13 : Rule := ⟨.direct, "国有不可移动文物", "", "转让、抵押"⟩
theorem rule_803b2cd5f430_13 (e : Evidence) :
    review check_803b2cd5f430_13 e = .conflict ↔ conflictFacts check_803b2cd5f430_13 e :=
  conflict_iff check_803b2cd5f430_13 e
example : tests check_803b2cd5f430_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十七条（节选）　古墓葬、古文化遗址保护范围内原已建成的工程设施和建设项目，不得再行增加建设项目和扩大生产规模。
直接禁止行为
-/
def check_803b2cd5f430_17 : Rule := ⟨.direct, "古墓葬、古文化遗址保护范围内原已建成的工程设施和建设项目，", "", "再行增加建设项目和扩大生产规模"⟩
theorem rule_803b2cd5f430_17 (e : Evidence) :
    review check_803b2cd5f430_17 e = .conflict ↔ conflictFacts check_803b2cd5f430_17 e :=
  conflict_iff check_803b2cd5f430_17 e
example : tests check_803b2cd5f430_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十三条（节选）　学校不得强迫未成年学生停课、退学或者违法开除未成年学生。
直接禁止行为
-/
def check_e363feb4d1f9_13 : Rule := ⟨.direct, "学校", "", "强迫未成年学生停课、退学或者违法开除未成年学生"⟩
theorem rule_e363feb4d1f9_13 (e : Evidence) :
    review check_e363feb4d1f9_13 e = .conflict ↔ conflictFacts check_e363feb4d1f9_13 e :=
  conflict_iff check_e363feb4d1f9_13 e
example : tests check_e363feb4d1f9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十六条（节选）　禁止对未成年人实施体罚或者侮辱、诽谤、恐吓、贬损等损害其身心健康的言行。
直接禁止行为
-/
def check_e363feb4d1f9_16 : Rule := ⟨.direct, "", "", "对未成年人实施体罚或者侮辱、诽谤、恐吓、贬损等损害其身心健康的言行"⟩
theorem rule_e363feb4d1f9_16 (e : Evidence) :
    review check_e363feb4d1f9_16 e = .conflict ↔ conflictFacts check_e363feb4d1f9_16 e :=
  conflict_iff check_e363feb4d1f9_16 e
example : tests check_e363feb4d1f9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十五条（节选）　村民委员会成员及其近亲属不得担任村务监督委员会成员。
直接禁止行为
-/
def check_d83a689ed2cf_25 : Rule := ⟨.direct, "村民委员会成员及其近亲属", "", "担任村务监督委员会成员"⟩
theorem rule_d83a689ed2cf_25 (e : Evidence) :
    review check_d83a689ed2cf_25 e = .conflict ↔ conflictFacts check_d83a689ed2cf_25 e :=
  conflict_iff check_d83a689ed2cf_25 e
example : tests check_d83a689ed2cf_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十八条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_516d8b90dda1_18 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_516d8b90dda1_18 (e : Evidence) :
    review check_516d8b90dda1_18 e = .conflict ↔ conflictFacts check_516d8b90dda1_18 e :=
  conflict_iff check_516d8b90dda1_18 e
example : tests check_516d8b90dda1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十九条（节选）　禁止将可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下。
直接禁止行为
-/
def check_516d8b90dda1_19 : Rule := ⟨.direct, "", "", "将可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下"⟩
theorem rule_516d8b90dda1_19 (e : Evidence) :
    review check_516d8b90dda1_19 e = .conflict ↔ conflictFacts check_516d8b90dda1_19 e :=
  conflict_iff check_516d8b90dda1_19 e
example : tests check_516d8b90dda1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第五条（节选）　渔政监督管理机构及其工作人员不得参与和从事渔业生产经营活动。
直接禁止行为
-/
def check_0cb718d21210_5 : Rule := ⟨.direct, "渔政监督管理机构及其工作人员", "", "参与和从事渔业生产经营活动"⟩
theorem rule_0cb718d21210_5 (e : Evidence) :
    review check_0cb718d21210_5 e = .conflict ↔ conflictFacts check_0cb718d21210_5 e :=
  conflict_iff check_0cb718d21210_5 e
example : tests check_0cb718d21210_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十条（节选）　在争议解决以前，任何一方不得改变生产经营现状和破坏养殖生产。
直接禁止行为
-/
def check_0cb718d21210_10 : Rule := ⟨.direct, "在争议解决以前，任何一方", "", "改变生产经营现状和破坏养殖生产"⟩
theorem rule_0cb718d21210_10 (e : Evidence) :
    review check_0cb718d21210_10 e = .conflict ↔ conflictFacts check_0cb718d21210_10 e :=
  conflict_iff check_0cb718d21210_10 e
example : tests check_0cb718d21210_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十一条（节选）　禁止捕捉、收购、贩运、销售青蛙。
直接禁止行为
-/
def check_0cb718d21210_21 : Rule := ⟨.direct, "", "", "捕捉、收购、贩运、销售青蛙"⟩
theorem rule_0cb718d21210_21 (e : Evidence) :
    review check_0cb718d21210_21 e = .conflict ↔ conflictFacts check_0cb718d21210_21 e :=
  conflict_iff check_0cb718d21210_21 e
example : tests check_0cb718d21210_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十二条（节选）　禁止围湖造田和填湖。
直接禁止行为
-/
def check_0cb718d21210_22 : Rule := ⟨.direct, "", "", "围湖造田和填湖"⟩
theorem rule_0cb718d21210_22 (e : Evidence) :
    review check_0cb718d21210_22 e = .conflict ↔ conflictFacts check_0cb718d21210_22 e :=
  conflict_iff check_0cb718d21210_22 e
example : tests check_0cb718d21210_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十三条（节选）　禁止在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告。
直接禁止行为
-/
def check_2ebef7767791_13 : Rule := ⟨.direct, "", "", "在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告"⟩
theorem rule_2ebef7767791_13 (e : Evidence) :
    review check_2ebef7767791_13 e = .conflict ↔ conflictFacts check_2ebef7767791_13 e :=
  conflict_iff check_2ebef7767791_13 e
example : tests check_2ebef7767791_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十五条（节选）　烟草专卖生产企业和烟草专卖批发企业，不得向无烟草专卖零售许可证的单位或者个人提供烟草制品。
直接禁止行为
-/
def check_2ebef7767791_15 : Rule := ⟨.direct, "烟草专卖生产企业和烟草专卖批发企业，", "", "向无烟草专卖零售许可证的单位或者个人提供烟草制品"⟩
theorem rule_2ebef7767791_15 (e : Evidence) :
    review check_2ebef7767791_15 e = .conflict ↔ conflictFacts check_2ebef7767791_15 e :=
  conflict_iff check_2ebef7767791_15 e
example : tests check_2ebef7767791_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十九条（节选）　禁止销售非法生产或者霉坏、变质的烟草制品。
直接禁止行为
-/
def check_2ebef7767791_19 : Rule := ⟨.direct, "", "", "销售非法生产或者霉坏、变质的烟草制品"⟩
theorem rule_2ebef7767791_19 (e : Evidence) :
    review check_2ebef7767791_19 e = .conflict ↔ conflictFacts check_2ebef7767791_19 e :=
  conflict_iff check_2ebef7767791_19 e
example : tests check_2ebef7767791_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十条（节选）　禁止销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品。
直接禁止行为
-/
def check_2ebef7767791_20 : Rule := ⟨.direct, "", "", "销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品"⟩
theorem rule_2ebef7767791_20 (e : Evidence) :
    review check_2ebef7767791_20 e = .conflict ↔ conflictFacts check_2ebef7767791_20 e :=
  conflict_iff check_2ebef7767791_20 e
example : tests check_2ebef7767791_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十四条（节选）　对血站所供血液的血型、血液成份、有效期等进行核查，不得将不符合标准的血液用于临床。
直接禁止行为
-/
def check_464f23542bda_14 : Rule := ⟨.direct, "对血站所供血液的血型、血液成份、有效期等进行核查，", "", "将不符合标准的血液用于临床"⟩
theorem rule_464f23542bda_14 (e : Evidence) :
    review check_464f23542bda_14 e = .conflict ↔ conflictFacts check_464f23542bda_14 e :=
  conflict_iff check_464f23542bda_14 e
example : tests check_464f23542bda_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第七条（节选）　矿山建设单位不得委托无证单位承担建设工程设计和施工。
直接禁止行为
-/
def check_1b9e4bea41df_7 : Rule := ⟨.direct, "矿山建设单位", "", "委托无证单位承担建设工程设计和施工"⟩
theorem rule_1b9e4bea41df_7 (e : Evidence) :
    review check_1b9e4bea41df_7 e = .conflict ↔ conflictFacts check_1b9e4bea41df_7 e :=
  conflict_iff check_1b9e4bea41df_7 e
example : tests check_1b9e4bea41df_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第九条（节选）　赡养人、扶养人对老年人负有赡养、扶助和保护的义务，不得歧视、侮辱、虐待、遗弃老年人。
直接禁止行为
-/
def check_ae7d3f2562ee_9 : Rule := ⟨.direct, "赡养人、扶养人对老年人负有赡养、扶助和保护的义务，", "", "歧视、侮辱、虐待、遗弃老年人"⟩
theorem rule_ae7d3f2562ee_9 (e : Evidence) :
    review check_ae7d3f2562ee_9 e = .conflict ↔ conflictFacts check_ae7d3f2562ee_9 e :=
  conflict_iff check_ae7d3f2562ee_9 e
example : tests check_ae7d3f2562ee_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第十三条（节选）　赡养人、扶养人或者其他亲属不得窃取、骗取、克扣或者强行索取老年人的财产；
直接禁止行为
-/
def check_ae7d3f2562ee_13 : Rule := ⟨.direct, "赡养人、扶养人或者其他亲属", "", "窃取、骗取、克扣或者强行索取老年人的财产"⟩
theorem rule_ae7d3f2562ee_13 (e : Evidence) :
    review check_ae7d3f2562ee_13 e = .conflict ↔ conflictFacts check_ae7d3f2562ee_13 e :=
  conflict_iff check_ae7d3f2562ee_13 e
example : tests check_ae7d3f2562ee_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十二条（节选）　任何单位不得对能源消费实行包费制。
直接禁止行为
-/
def check_60eb3371f326_22 : Rule := ⟨.direct, "任何单位", "", "对能源消费实行包费制"⟩
theorem rule_60eb3371f326_22 (e : Evidence) :
    review check_60eb3371f326_22 e = .conflict ↔ conflictFacts check_60eb3371f326_22 e :=
  conflict_iff check_60eb3371f326_22 e
example : tests check_60eb3371f326_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第九条（节选）　报废机动车回收机构不得将报废机动车出售。
直接禁止行为
-/
def check_c95c89e21102_9 : Rule := ⟨.direct, "报废机动车回收机构", "", "将报废机动车出售"⟩
theorem rule_c95c89e21102_9 (e : Evidence) :
    review check_c95c89e21102_9 e = .conflict ↔ conflictFacts check_c95c89e21102_9 e :=
  conflict_iff check_c95c89e21102_9 e
example : tests check_c95c89e21102_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十条（节选）　任何单位和个人不得要求机动车到指定的场所进行检验、维修或者保养；
直接禁止行为
-/
def check_c95c89e21102_10 : Rule := ⟨.direct, "任何单位和个人", "", "要求机动车到指定的场所进行检验、维修或者保养"⟩
theorem rule_c95c89e21102_10 (e : Evidence) :
    review check_c95c89e21102_10 e = .conflict ↔ conflictFacts check_c95c89e21102_10 e :=
  conflict_iff check_c95c89e21102_10 e
example : tests check_c95c89e21102_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十五条（节选）　其他任何单位和个人不得设置、占用、撤除道路停车泊位。
直接禁止行为
-/
def check_c95c89e21102_25 : Rule := ⟨.direct, "其他任何单位和个人", "", "设置、占用、撤除道路停车泊位"⟩
theorem rule_c95c89e21102_25 (e : Evidence) :
    review check_c95c89e21102_25 e = .conflict ↔ conflictFacts check_c95c89e21102_25 e :=
  conflict_iff check_c95c89e21102_25 e
example : tests check_c95c89e21102_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十四条（节选）　公安机关交通管理部门不得在法定的收费项目和标准以外收取任何费用。
直接禁止行为
-/
def check_c95c89e21102_54 : Rule := ⟨.direct, "公安机关交通管理部门", "", "在法定的收费项目和标准以外收取任何费用"⟩
theorem rule_c95c89e21102_54 (e : Evidence) :
    review check_c95c89e21102_54 e = .conflict ↔ conflictFacts check_c95c89e21102_54 e :=
  conflict_iff check_c95c89e21102_54 e
example : tests check_c95c89e21102_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十六条（节选）　在国家和省重点保护的野生动物的主要生息繁衍地区和水域不得建设污染生息环境的生产设施。
直接禁止行为
-/
def check_5354f9d80627_16 : Rule := ⟨.direct, "在国家和省重点保护的野生动物的主要生息繁衍地区和水域", "", "建设污染生息环境的生产设施"⟩
theorem rule_5354f9d80627_16 (e : Evidence) :
    review check_5354f9d80627_16 e = .conflict ↔ conflictFacts check_5354f9d80627_16 e :=
  conflict_iff check_5354f9d80627_16 e
example : tests check_5354f9d80627_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十二条（节选）　禁止破坏、侵占、毁损堤防、水闸、护岸、泵站、排水渠系等防洪排涝工程和气象、水文、通讯设施、测量标志以及防汛备用器材、物料等行为。
直接禁止行为
-/
def check_b04108c9d107_22 : Rule := ⟨.direct, "", "", "破坏、侵占、毁损堤防、水闸、护岸、泵站、排水渠系等防洪排涝工程和气象、水文、通讯设施、测量标志以及防汛备用器材、物料等行为"⟩
theorem rule_b04108c9d107_22 (e : Evidence) :
    review check_b04108c9d107_22 e = .conflict ↔ conflictFacts check_b04108c9d107_22 e :=
  conflict_iff check_b04108c9d107_22 e
example : tests check_b04108c9d107_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十四条（节选）　依法启用蓄滞洪区，任何单位和个人不得阻拦、拖延。
直接禁止行为
-/
def check_b04108c9d107_24 : Rule := ⟨.direct, "依法启用蓄滞洪区，任何单位和个人", "", "阻拦、拖延"⟩
theorem rule_b04108c9d107_24 (e : Evidence) :
    review check_b04108c9d107_24 e = .conflict ↔ conflictFacts check_b04108c9d107_24 e :=
  conflict_iff check_b04108c9d107_24 e
example : tests check_b04108c9d107_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第五十九条（节选）　情节严重的，五年内不得参加享受政府培训补贴的招标。
直接禁止行为
-/
def check_436973e351c5_59 : Rule := ⟨.direct, "情节严重的，五年内", "", "参加享受政府培训补贴的招标"⟩
theorem rule_436973e351c5_59 (e : Evidence) :
    review check_436973e351c5_59 e = .conflict ↔ conflictFacts check_436973e351c5_59 e :=
  conflict_iff check_436973e351c5_59 e
example : tests check_436973e351c5_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十二条（节选）　广播电视站不得出租、转让、承包给其他单位或者个人。
直接禁止行为
-/
def check_361ff688f952_12 : Rule := ⟨.direct, "广播电视站", "", "出租、转让、承包给其他单位或者个人"⟩
theorem rule_361ff688f952_12 (e : Evidence) :
    review check_361ff688f952_12 e = .conflict ↔ conflictFacts check_361ff688f952_12 e :=
  conflict_iff check_361ff688f952_12 e
example : tests check_361ff688f952_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十一条（节选）　不得为非法开办的节目以及来源非法的广播电视信号提供传送服务；
直接禁止行为
-/
def check_361ff688f952_21 : Rule := ⟨.direct, "", "", "为非法开办的节目以及来源非法的广播电视信号提供传送服务"⟩
theorem rule_361ff688f952_21 (e : Evidence) :
    review check_361ff688f952_21 e = .conflict ↔ conflictFacts check_361ff688f952_21 e :=
  conflict_iff check_361ff688f952_21 e
example : tests check_361ff688f952_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三条（节选）　禁止以任何形式垄断建筑市场或者以不正当竞争手段扰乱建筑市场秩序。
直接禁止行为
-/
def check_6f4ef5f0be3e_3 : Rule := ⟨.direct, "", "", "以任何形式垄断建筑市场或者以不正当竞争手段扰乱建筑市场秩序"⟩
theorem rule_6f4ef5f0be3e_3 (e : Evidence) :
    review check_6f4ef5f0be3e_3 e = .conflict ↔ conflictFacts check_6f4ef5f0be3e_3 e :=
  conflict_iff check_6f4ef5f0be3e_3 e
example : tests check_6f4ef5f0be3e_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十二条（节选）　个人或者不具有公开募捐资格的组织不得开展公开募捐。
直接禁止行为
-/
def check_43035e93b678_12 : Rule := ⟨.direct, "个人或者不具有公开募捐资格的组织", "", "开展公开募捐"⟩
theorem rule_43035e93b678_12 (e : Evidence) :
    review check_43035e93b678_12 e = .conflict ↔ conflictFacts check_43035e93b678_12 e :=
  conflict_iff check_43035e93b678_12 e
example : tests check_43035e93b678_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十七条（节选）　禁止使用带有侮辱少数民族性质的称谓、地名。
直接禁止行为
-/
def check_862d13e5b518_17 : Rule := ⟨.direct, "", "", "使用带有侮辱少数民族性质的称谓、地名"⟩
theorem rule_862d13e5b518_17 (e : Evidence) :
    review check_862d13e5b518_17 e = .conflict ↔ conflictFacts check_862d13e5b518_17 e :=
  conflict_iff check_862d13e5b518_17 e
example : tests check_862d13e5b518_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第三十五条（节选）　任何企业事业单位不得以生活习惯为由拒绝录用散居少数民族公民。
直接禁止行为
-/
def check_862d13e5b518_35 : Rule := ⟨.direct, "任何企业事业单位", "", "以生活习惯为由拒绝录用散居少数民族公民"⟩
theorem rule_862d13e5b518_35 (e : Evidence) :
    review check_862d13e5b518_35 e = .conflict ↔ conflictFacts check_862d13e5b518_35 e :=
  conflict_iff check_862d13e5b518_35 e
example : tests check_862d13e5b518_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十四条（节选）　各项采伐限额指标，不得互相挪用。
直接禁止行为
-/
def check_f689939c800a_24 : Rule := ⟨.direct, "各项采伐限额指标，", "", "互相挪用"⟩
theorem rule_f689939c800a_24 (e : Evidence) :
    review check_f689939c800a_24 e = .conflict ↔ conflictFacts check_f689939c800a_24 e :=
  conflict_iff check_f689939c800a_24 e
example : tests check_f689939c800a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第四条（节选）　严禁乱占滥用和破坏林地。
直接禁止行为
-/
def check_c5379a1fe1a7_4 : Rule := ⟨.direct, "", "", "乱占滥用和破坏林地"⟩
theorem rule_c5379a1fe1a7_4 (e : Evidence) :
    review check_c5379a1fe1a7_4 e = .conflict ↔ conflictFacts check_c5379a1fe1a7_4 e :=
  conflict_iff check_c5379a1fe1a7_4 e
example : tests check_c5379a1fe1a7_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十二条（节选）　使用林地的单位和个人，不得擅自改变林地用途。
擅自行为限制
-/
def check_c5379a1fe1a7_12 : Rule := ⟨.unilateral, "使用林地的单位和个人，", "擅自", "改变林地用途"⟩
theorem rule_c5379a1fe1a7_12 (e : Evidence) :
    review check_c5379a1fe1a7_12 e = .conflict ↔ conflictFacts check_c5379a1fe1a7_12 e :=
  conflict_iff check_c5379a1fe1a7_12 e
example : tests check_c5379a1fe1a7_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十三条（节选）　对不符合建筑节能强制性标准的项目，规划主管部门不得颁发建设工程规划许可证。
直接禁止行为
-/
def check_eb0208c26ead_13 : Rule := ⟨.direct, "对不符合建筑节能强制性标准的项目，规划主管部门", "", "颁发建设工程规划许可证"⟩
theorem rule_eb0208c26ead_13 (e : Evidence) :
    review check_eb0208c26ead_13 e = .conflict ↔ conflictFacts check_eb0208c26ead_13 e :=
  conflict_iff check_eb0208c26ead_13 e
example : tests check_eb0208c26ead_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十二条（节选）　不得传播虚假、过时的灾害性天气警报和预警信号。
直接禁止行为
-/
def check_8d472559ef07_22 : Rule := ⟨.direct, "", "", "传播虚假、过时的灾害性天气警报和预警信号"⟩
theorem rule_8d472559ef07_22 (e : Evidence) :
    review check_8d472559ef07_22 e = .conflict ↔ conflictFacts check_8d472559ef07_22 e :=
  conflict_iff check_8d472559ef07_22 e
example : tests check_8d472559ef07_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十九条（节选）　禁止传播虚假或者非法获取的气象灾情。
直接禁止行为
-/
def check_8d472559ef07_29 : Rule := ⟨.direct, "", "", "传播虚假或者非法获取的气象灾情"⟩
theorem rule_8d472559ef07_29 (e : Evidence) :
    review check_8d472559ef07_29 e = .conflict ↔ conflictFacts check_8d472559ef07_29 e :=
  conflict_iff check_8d472559ef07_29 e
example : tests check_8d472559ef07_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十条（节选）　禁止违反排污许可证的规定排放水污染物。
直接禁止行为
-/
def check_11584eabb1f8_20 : Rule := ⟨.direct, "", "", "违反排污许可证的规定排放水污染物"⟩
theorem rule_11584eabb1f8_20 (e : Evidence) :
    review check_11584eabb1f8_20 e = .conflict ↔ conflictFacts check_11584eabb1f8_20 e :=
  conflict_iff check_11584eabb1f8_20 e
example : tests check_11584eabb1f8_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十六条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_11584eabb1f8_26 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_11584eabb1f8_26 (e : Evidence) :
    review check_11584eabb1f8_26 e = .conflict ↔ conflictFacts check_11584eabb1f8_26 e :=
  conflict_iff check_11584eabb1f8_26 e
example : tests check_11584eabb1f8_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十九条（节选）　禁止在毗邻地表水体的区域和泄洪区内建设垃圾堆放场、处理场和垃圾处理设施；
直接禁止行为
-/
def check_11584eabb1f8_39 : Rule := ⟨.direct, "", "", "在毗邻地表水体的区域和泄洪区内建设垃圾堆放场、处理场和垃圾处理设施"⟩
theorem rule_11584eabb1f8_39 (e : Evidence) :
    review check_11584eabb1f8_39 e = .conflict ↔ conflictFacts check_11584eabb1f8_39 e :=
  conflict_iff check_11584eabb1f8_39 e
example : tests check_11584eabb1f8_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十三条（节选）　使用公开的水环境信息，不得损害国家利益、公共利益和他人的合法权益。
直接禁止行为
-/
def check_11584eabb1f8_63 : Rule := ⟨.direct, "使用公开的水环境信息，", "", "损害国家利益、公共利益和他人的合法权益"⟩
theorem rule_11584eabb1f8_63 (e : Evidence) :
    review check_11584eabb1f8_63 e = .conflict ↔ conflictFacts check_11584eabb1f8_63 e :=
  conflict_iff check_11584eabb1f8_63 e
example : tests check_11584eabb1f8_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十七条（节选）　禁止在依法划定的砂石禁采区采砂、无证采砂、未按照批准的范围和作业方式采砂等非法采砂行为。
直接禁止行为
-/
def check_9e49b8e8a7f1_27 : Rule := ⟨.direct, "", "", "在依法划定的砂石禁采区采砂、无证采砂、未按照批准的范围和作业方式采砂等非法采砂行为"⟩
theorem rule_9e49b8e8a7f1_27 (e : Evidence) :
    review check_9e49b8e8a7f1_27 e = .conflict ↔ conflictFacts check_9e49b8e8a7f1_27 e :=
  conflict_iff check_9e49b8e8a7f1_27 e
example : tests check_9e49b8e8a7f1_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十六条（节选）　未依法进行生态环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_9e49b8e8a7f1_56 : Rule := ⟨.direct, "未依法进行生态环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_9e49b8e8a7f1_56 (e : Evidence) :
    review check_9e49b8e8a7f1_56 e = .conflict ↔ conflictFacts check_9e49b8e8a7f1_56 e :=
  conflict_iff check_9e49b8e8a7f1_56 e
example : tests check_9e49b8e8a7f1_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十四条（节选）　禁止利用渗井、渗坑、裂隙、溶洞以及私设暗管等方式向地下水排放污染物。
直接禁止行为
-/
def check_c678db679fa1_34 : Rule := ⟨.direct, "", "", "利用渗井、渗坑、裂隙、溶洞以及私设暗管等方式向地下水排放污染物"⟩
theorem rule_c678db679fa1_34 (e : Evidence) :
    review check_c678db679fa1_34 e = .conflict ↔ conflictFacts check_c678db679fa1_34 e :=
  conflict_iff check_c678db679fa1_34 e
example : tests check_c678db679fa1_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十二条（节选）　禁止在禁采区和禁采期从事采砂活动。
直接禁止行为
-/
def check_4eae8bf072a2_12 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事采砂活动"⟩
theorem rule_4eae8bf072a2_12 (e : Evidence) :
    review check_4eae8bf072a2_12 e = .conflict ↔ conflictFacts check_4eae8bf072a2_12 e :=
  conflict_iff check_4eae8bf072a2_12 e
example : tests check_4eae8bf072a2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十六条（节选）　任何采砂船舶不得在禁采区滞留；
直接禁止行为
-/
def check_4eae8bf072a2_26 : Rule := ⟨.direct, "任何采砂船舶", "", "在禁采区滞留"⟩
theorem rule_4eae8bf072a2_26 (e : Evidence) :
    review check_4eae8bf072a2_26 e = .conflict ↔ conflictFacts check_4eae8bf072a2_26 e :=
  conflict_iff check_4eae8bf072a2_26 e
example : tests check_4eae8bf072a2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第五十四条（节选）　参与流动人口服务和管理工作的单位和个人对获悉的流动人口信息都负有保密义务，不得泄露或者用于法定职责以外的用途。
直接禁止行为
-/
def check_176346ce7c47_54 : Rule := ⟨.direct, "参与流动人口服务和管理工作的单位和个人对获悉的流动人口信息都负有保密义务，", "", "泄露或者用于法定职责以外的用途"⟩
theorem rule_176346ce7c47_54 (e : Evidence) :
    review check_176346ce7c47_54 e = .conflict ↔ conflictFacts check_176346ce7c47_54 e :=
  conflict_iff check_176346ce7c47_54 e
example : tests check_176346ce7c47_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十六条（节选）　物业服务人不得采取停止供电、供水、供热、供燃气等方式催交物业费。
直接禁止行为
-/
def check_95bd2cc527c3_36 : Rule := ⟨.direct, "物业服务人", "", "采取停止供电、供水、供热、供燃气等方式催交物业费"⟩
theorem rule_95bd2cc527c3_36 (e : Evidence) :
    review check_95bd2cc527c3_36 e = .conflict ↔ conflictFacts check_95bd2cc527c3_36 e :=
  conflict_iff check_95bd2cc527c3_36 e
example : tests check_95bd2cc527c3_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十四条（节选）　禁止生产、销售或者使用不合格的消防产品以及国家明令淘汰的消防产品。
直接禁止行为
-/
def check_0292a1a33743_24 : Rule := ⟨.direct, "", "", "生产、销售或者使用不合格的消防产品以及国家明令淘汰的消防产品"⟩
theorem rule_0292a1a33743_24 (e : Evidence) :
    review check_0292a1a33743_24 e = .conflict ↔ conflictFacts check_0292a1a33743_24 e :=
  conflict_iff check_0292a1a33743_24 e
example : tests check_0292a1a33743_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十六条（节选）　国家综合性消防救援队、专职消防队扑救火灾、实施应急救援，不得收取任何费用。
直接禁止行为
-/
def check_0292a1a33743_46 : Rule := ⟨.direct, "国家综合性消防救援队、专职消防队扑救火灾、实施应急救援，", "", "收取任何费用"⟩
theorem rule_0292a1a33743_46 (e : Evidence) :
    review check_0292a1a33743_46 e = .conflict ↔ conflictFacts check_0292a1a33743_46 e :=
  conflict_iff check_0292a1a33743_46 e
example : tests check_0292a1a33743_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第三十二条（节选）　禁止利用渗井、渗坑、裂隙、溶洞以及私设暗管等方式向地下水体排放水污染物。
直接禁止行为
-/
def check_c29499afb362_32 : Rule := ⟨.direct, "", "", "利用渗井、渗坑、裂隙、溶洞以及私设暗管等方式向地下水体排放水污染物"⟩
theorem rule_c29499afb362_32 (e : Evidence) :
    review check_c29499afb362_32 e = .conflict ↔ conflictFacts check_c29499afb362_32 e :=
  conflict_iff check_c29499afb362_32 e
example : tests check_c29499afb362_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十四条（节选）　禁止在湖泊控制区内从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动。
直接禁止行为
-/
def check_a6386d3bf255_24 : Rule := ⟨.direct, "", "", "在湖泊控制区内从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动"⟩
theorem rule_a6386d3bf255_24 (e : Evidence) :
    review check_a6386d3bf255_24 e = .conflict ↔ conflictFacts check_a6386d3bf255_24 e :=
  conflict_iff check_a6386d3bf255_24 e
example : tests check_a6386d3bf255_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三十六条（节选）　禁止向湖泊及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物。
直接禁止行为
-/
def check_a6386d3bf255_36 : Rule := ⟨.direct, "", "", "向湖泊及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物"⟩
theorem rule_a6386d3bf255_36 (e : Evidence) :
    review check_a6386d3bf255_36 e = .conflict ↔ conflictFacts check_a6386d3bf255_36 e :=
  conflict_iff check_a6386d3bf255_36 e
example : tests check_a6386d3bf255_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第四十二条（节选）　在城区湖泊和具有饮用水水源功能的湖泊从事经营的船舶，不得使用汽油、柴油等污染水体的燃料。
直接禁止行为
-/
def check_a6386d3bf255_42 : Rule := ⟨.direct, "在城区湖泊和具有饮用水水源功能的湖泊从事经营的船舶，", "", "使用汽油、柴油等污染水体的燃料"⟩
theorem rule_a6386d3bf255_42 (e : Evidence) :
    review check_a6386d3bf255_42 e = .conflict ↔ conflictFacts check_a6386d3bf255_42 e :=
  conflict_iff check_a6386d3bf255_42 e
example : tests check_a6386d3bf255_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十六条（节选）　架空电力线路安全跨越房屋的，被跨越的房屋不得再行增加高度。
直接禁止行为
-/
def check_1bdfdbe77caf_36 : Rule := ⟨.direct, "架空电力线路安全跨越房屋的，被跨越的房屋", "", "再行增加高度"⟩
theorem rule_1bdfdbe77caf_36 (e : Evidence) :
    review check_1bdfdbe77caf_36 e = .conflict ↔ conflictFacts check_1bdfdbe77caf_36 e :=
  conflict_iff check_1bdfdbe77caf_36 e
example : tests check_1bdfdbe77caf_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第二十五条（节选）　电梯维护保养单位不得转包分包或者以授权、委托、挂靠等方式变相转包分包电梯维护保养业务；
直接禁止行为
-/
def check_12ea15f0c5c4_25 : Rule := ⟨.direct, "电梯维护保养单位", "", "转包分包或者以授权、委托、挂靠等方式变相转包分包电梯维护保养业务"⟩
theorem rule_12ea15f0c5c4_25 (e : Evidence) :
    review check_12ea15f0c5c4_25 e = .conflict ↔ conflictFacts check_12ea15f0c5c4_25 e :=
  conflict_iff check_12ea15f0c5c4_25 e
example : tests check_12ea15f0c5c4_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十三条（节选）　禁止在生鲜乳生产、收购、贮存、运输和销售过程中添加任何物质。
直接禁止行为
-/
def check_84aaa05e14de_33 : Rule := ⟨.direct, "", "", "在生鲜乳生产、收购、贮存、运输和销售过程中添加任何物质"⟩
theorem rule_84aaa05e14de_33 (e : Evidence) :
    review check_84aaa05e14de_33 e = .conflict ↔ conflictFacts check_84aaa05e14de_33 e :=
  conflict_iff check_84aaa05e14de_33 e
example : tests check_84aaa05e14de_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十一条（节选）　禁止采取破坏性开采方法开采矿产资源。
直接禁止行为
-/
def check_5816917c217b_21 : Rule := ⟨.direct, "", "", "采取破坏性开采方法开采矿产资源"⟩
theorem rule_5816917c217b_21 (e : Evidence) :
    review check_5816917c217b_21 e = .conflict ↔ conflictFacts check_5816917c217b_21 e :=
  conflict_iff check_5816917c217b_21 e
example : tests check_5816917c217b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第十五条（节选）　禁止擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧磷石膏。
擅自行为限制
-/
def check_218f6b4eadcd_15 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧磷石膏"⟩
theorem rule_218f6b4eadcd_15 (e : Evidence) :
    review check_218f6b4eadcd_15 e = .conflict ↔ conflictFacts check_218f6b4eadcd_15 e :=
  conflict_iff check_218f6b4eadcd_15 e
example : tests check_218f6b4eadcd_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十四条（节选）　任何组织和个人不得侵占、挪用和任意调拨科协的资产、经费；
直接禁止行为
-/
def check_bdaaecb9f166_24 : Rule := ⟨.direct, "任何组织和个人", "", "侵占、挪用和任意调拨科协的资产、经费"⟩
theorem rule_bdaaecb9f166_24 (e : Evidence) :
    review check_bdaaecb9f166_24 e = .conflict ↔ conflictFacts check_bdaaecb9f166_24 e :=
  conflict_iff check_bdaaecb9f166_24 e
example : tests check_bdaaecb9f166_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十九条（节选）　禁止红十字会以外的单位和个人以红十字会的名义开展募捐和接受捐赠。
直接禁止行为
-/
def check_0bf31ff8f023_19 : Rule := ⟨.direct, "", "", "红十字会以外的单位和个人以红十字会的名义开展募捐和接受捐赠"⟩
theorem rule_0bf31ff8f023_19 (e : Evidence) :
    review check_0bf31ff8f023_19 e = .conflict ↔ conflictFacts check_0bf31ff8f023_19 e :=
  conflict_iff check_0bf31ff8f023_19 e
example : tests check_0bf31ff8f023_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十三条（节选）　捐赠财产不得用于红十字会机构及其在编人员的经费支出。
直接禁止行为
-/
def check_0bf31ff8f023_23 : Rule := ⟨.direct, "捐赠财产", "", "用于红十字会机构及其在编人员的经费支出"⟩
theorem rule_0bf31ff8f023_23 (e : Evidence) :
    review check_0bf31ff8f023_23 e = .conflict ↔ conflictFacts check_0bf31ff8f023_23 e :=
  conflict_iff check_0bf31ff8f023_23 e
example : tests check_0bf31ff8f023_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第三十七条（节选）　不得阻碍红十字会工作人员依法履行职责。
直接禁止行为
-/
def check_0bf31ff8f023_37 : Rule := ⟨.direct, "", "", "阻碍红十字会工作人员依法履行职责"⟩
theorem rule_0bf31ff8f023_37 (e : Evidence) :
    review check_0bf31ff8f023_37 e = .conflict ↔ conflictFacts check_0bf31ff8f023_37 e :=
  conflict_iff check_0bf31ff8f023_37 e
example : tests check_0bf31ff8f023_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第二十一条（节选）　禁止向耕地排放或者倾倒废水、废气、固体废物等有毒有害物质。
直接禁止行为
-/
def check_bfd734c6c040_21 : Rule := ⟨.direct, "", "", "向耕地排放或者倾倒废水、废气、固体废物等有毒有害物质"⟩
theorem rule_bfd734c6c040_21 (e : Evidence) :
    review check_bfd734c6c040_21 e = .conflict ↔ conflictFacts check_bfd734c6c040_21 e :=
  conflict_iff check_bfd734c6c040_21 e
example : tests check_bfd734c6c040_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十四条（节选）　禁止虚报、瞒报、伪造、篡改原始用水记录台账。
直接禁止行为
-/
def check_bc94d2a8ca32_14 : Rule := ⟨.direct, "", "", "虚报、瞒报、伪造、篡改原始用水记录台账"⟩
theorem rule_bc94d2a8ca32_14 (e : Evidence) :
    review check_bc94d2a8ca32_14 e = .conflict ↔ conflictFacts check_bc94d2a8ca32_14 e :=
  conflict_iff check_bc94d2a8ca32_14 e
example : tests check_bc94d2a8ca32_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十五条（节选）　禁止生产、销售不符合节水强制性标准的用水产品。
直接禁止行为
-/
def check_bc94d2a8ca32_25 : Rule := ⟨.direct, "", "", "生产、销售不符合节水强制性标准的用水产品"⟩
theorem rule_bc94d2a8ca32_25 (e : Evidence) :
    review check_bc94d2a8ca32_25 e = .conflict ↔ conflictFacts check_bc94d2a8ca32_25 e :=
  conflict_iff check_bc94d2a8ca32_25 e
example : tests check_bc94d2a8ca32_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
