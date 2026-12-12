import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十二条（节选）　行政执法机关逾期不执行行政执法监督意见书或者监督事项涉及重大问题的，行政执法监督机关可以制发行政执法监督决定书。
条件许可行为
-/
def check_7a14496b584e_22 : Rule := ⟨.may, some "行政执法机关逾期不执行行政执法监督意见书或者监督事项涉及重大问题的", some "行政执法监督机关", "制发行政执法监督决定书"⟩
theorem rule_7a14496b584e_22 (x : Request) :
    basis check_7a14496b584e_22 x = .allowed ↔ established check_7a14496b584e_22 x :=
  basis_iff check_7a14496b584e_22 x
example : tests check_7a14496b584e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第三十八条（节选）　辅警履行职责期间，可以驾驶与驾驶证准驾车型相符的警用车辆、警用摩托车等交通工具。
条件许可行为
-/
def check_e4fbd3fe73ca_38 : Rule := ⟨.may, some "辅警履行职责期间", none, "驾驶与驾驶证准驾车型相符的警用车辆、警用摩托车等交通工具"⟩
theorem rule_e4fbd3fe73ca_38 (x : Request) :
    basis check_e4fbd3fe73ca_38 x = .allowed ↔ established check_e4fbd3fe73ca_38 x :=
  basis_iff check_e4fbd3fe73ca_38 x
example : tests check_e4fbd3fe73ca_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_8f2b8b2069c3_48 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_8f2b8b2069c3_48 (x : Request) :
    basis check_8f2b8b2069c3_48 x = .allowed ↔ established check_8f2b8b2069c3_48 x :=
  basis_iff check_8f2b8b2069c3_48 x
example : tests check_8f2b8b2069c3_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十九条（节选）　被审计单位对审计部门做出的审计决定不服的，可以依法申请审计复议。
条件许可行为
-/
def check_e77297139ef6_19 : Rule := ⟨.may, some "被审计单位对审计部门做出的审计决定不服的", none, "依法申请审计复议"⟩
theorem rule_e77297139ef6_19 (x : Request) :
    basis check_e77297139ef6_19 x = .allowed ↔ established check_e77297139ef6_19 x :=
  basis_iff check_e77297139ef6_19 x
example : tests check_e77297139ef6_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十六条（节选）　邮政企业可以在其营业场所、投递场所设置供用户租用的专用信箱。
主体许可行为
-/
def check_1dd78c77459d_16 : Rule := ⟨.may, none, some "邮政企业", "在其营业场所、投递场所设置供用户租用的专用信箱"⟩
theorem rule_1dd78c77459d_16 (x : Request) :
    basis check_1dd78c77459d_16 x = .allowed ↔ established check_1dd78c77459d_16 x :=
  basis_iff check_1dd78c77459d_16 x
example : tests check_1dd78c77459d_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第九条（节选）　县级以上人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_cd97ca87bbe7_9 : Rule := ⟨.may, none, some "县级以上人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_cd97ca87bbe7_9 (x : Request) :
    basis check_cd97ca87bbe7_9 x = .allowed ↔ established check_cd97ca87bbe7_9 x :=
  basis_iff check_cd97ca87bbe7_9 x
example : tests check_cd97ca87bbe7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第六条（节选）　县级以上人民代表大会及其常务委员会可以通过听取和审议政府专项工作报告、执法检查、专题调研、专题审议、询问、质询、特定问题调查、规范性文件备案审查、预算联网监督和满意度测评等方式开展预算审查监督；
主体许可行为
-/
def check_6fa6cdae210a_6 : Rule := ⟨.may, none, some "县级以上人民代表大会及其常务委员会", "通过听取和审议政府专项工作报告、执法检查、专题调研、专题审议、询问、质询、特定问题调查、规范性文件备案审查、预算联网监督和满意度测评等方式开展预算审查监督"⟩
theorem rule_6fa6cdae210a_6 (x : Request) :
    basis check_6fa6cdae210a_6 x = .allowed ↔ established check_6fa6cdae210a_6 x :=
  basis_iff check_6fa6cdae210a_6 x
example : tests check_6fa6cdae210a_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十五条（节选）　省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会可以有重点地对本级人民政府部门预算草案进行初步审查。
主体许可行为
-/
def check_6fa6cdae210a_15 : Rule := ⟨.may, none, some "省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会", "有重点地对本级人民政府部门预算草案进行初步审查"⟩
theorem rule_6fa6cdae210a_15 (x : Request) :
    basis check_6fa6cdae210a_15 x = .allowed ↔ established check_6fa6cdae210a_15 x :=
  basis_iff check_6fa6cdae210a_15 x
example : tests check_6fa6cdae210a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十九条（节选）　县级以上人民代表大会常务委员会听取和审议审计查出突出问题整改情况报告时，可以对审计查出突出问题整改情况报告进行满意度测评。
条件许可行为
-/
def check_6fa6cdae210a_49 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会听取和审议审计查出突出问题整改情况报告时", none, "对审计查出突出问题整改情况报告进行满意度测评"⟩
theorem rule_6fa6cdae210a_49 (x : Request) :
    basis check_6fa6cdae210a_49 x = .allowed ↔ established check_6fa6cdae210a_49 x :=
  basis_iff check_6fa6cdae210a_49 x
example : tests check_6fa6cdae210a_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第四十四条（节选）　食品小作坊、小餐饮和食品摊贩生产经营者、食品行业协会、消费者协会等发现执法人员在执法过程中有违反法律、法规规定的行为以及不规范执法行为的，可以向其主管部门或者监察机关投诉、举报。
条件许可行为
-/
def check_24bcf4fbd2f5_44 : Rule := ⟨.may, some "食品小作坊、小餐饮和食品摊贩生产经营者、食品行业协会、消费者协会等发现执法人员在执法过程中有违反法律、法规规定的行为以及不规范执法行为的", none, "向其主管部门或者监察机关投诉、举报"⟩
theorem rule_24bcf4fbd2f5_44 (x : Request) :
    basis check_24bcf4fbd2f5_44 x = .allowed ↔ established check_24bcf4fbd2f5_44 x :=
  basis_iff check_24bcf4fbd2f5_44 x
example : tests check_24bcf4fbd2f5_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十八条（节选）　食盐价格显著上涨或者有可能显著上涨时，省人民政府可以依法采取价格干预或者其他应急措施。
条件许可行为
-/
def check_3dbf31db2e1d_18 : Rule := ⟨.may, some "食盐价格显著上涨或者有可能显著上涨时", some "省人民政府", "依法采取价格干预或者其他应急措施"⟩
theorem rule_3dbf31db2e1d_18 (x : Request) :
    basis check_3dbf31db2e1d_18 x = .allowed ↔ established check_3dbf31db2e1d_18 x :=
  basis_iff check_3dbf31db2e1d_18 x
example : tests check_3dbf31db2e1d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十六条（节选）　县级以上人民政府可以委托本行政区域内食盐定点生产企业、批发企业实施食盐动态储备。
主体许可行为
-/
def check_3dbf31db2e1d_26 : Rule := ⟨.may, none, some "县级以上人民政府", "委托本行政区域内食盐定点生产企业、批发企业实施食盐动态储备"⟩
theorem rule_3dbf31db2e1d_26 (x : Request) :
    basis check_3dbf31db2e1d_26 x = .allowed ↔ established check_3dbf31db2e1d_26 x :=
  basis_iff check_3dbf31db2e1d_26 x
example : tests check_3dbf31db2e1d_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十九条（节选）　设区的市、县（市、区）人民政府可以设立高新技术产业发展专项资金。
主体许可行为
-/
def check_28b65dc24aef_39 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "设立高新技术产业发展专项资金"⟩
theorem rule_28b65dc24aef_39 (x : Request) :
    basis check_28b65dc24aef_39 x = .allowed ↔ established check_28b65dc24aef_39 x :=
  basis_iff check_28b65dc24aef_39 x
example : tests check_28b65dc24aef_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十四条（节选）　创业投资机构将其总投资的70%以上投向高新技术产业发展项目的，可以按照当年总收益的3%至5%提取风险补偿金；
条件许可行为
-/
def check_28b65dc24aef_44 : Rule := ⟨.may, some "创业投资机构将其总投资的70%以上投向高新技术产业发展项目的", none, "按照当年总收益的3%至5%提取风险补偿金"⟩
theorem rule_28b65dc24aef_44 (x : Request) :
    basis check_28b65dc24aef_44 x = .allowed ↔ established check_28b65dc24aef_44 x :=
  basis_iff check_28b65dc24aef_44 x
example : tests check_28b65dc24aef_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
