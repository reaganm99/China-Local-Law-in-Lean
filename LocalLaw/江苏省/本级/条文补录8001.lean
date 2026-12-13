import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十四条（节选）　除法律、法规另有规定外，不得强制或者变相强制中小企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向中小企业收费或者变相收费。
另有规定例外核对
-/
def check_9d2013bf8d66_64 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得强制或者变相强制中小企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向中小企业收费或者变相收费", .law, [.regulation], false⟩
theorem rule_9d2013bf8d66_64 (e : Evidence) :
    review check_9d2013bf8d66_64 e = branch check_9d2013bf8d66_64 ↔ matched check_9d2013bf8d66_64 e :=
  branch_iff check_9d2013bf8d66_64 e
example : tests check_9d2013bf8d66_64 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三十九条（节选）　政务服务事项应当按照国家和省有关规定纳入一体化在线政务服务平台办理，实行“一网通办”，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_db1269d466ad_39 : Rule :=
  ⟨"政务服务事项应当按照国家和省有关规定纳入一体化在线政务服务平台办理，实行“一网通办”，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_db1269d466ad_39 (e : Evidence) :
    review check_db1269d466ad_39 e = branch check_db1269d466ad_39 ↔ matched check_db1269d466ad_39 e :=
  branch_iff check_db1269d466ad_39 e
example : tests check_db1269d466ad_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十条（节选）　除法律、法规另有规定外，同级行政机关和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行。
另有规定例外核对
-/
def check_db1269d466ad_40 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同级行政机关和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行", .law, [.regulation], false⟩
theorem rule_db1269d466ad_40 (e : Evidence) :
    review check_db1269d466ad_40 e = branch check_db1269d466ad_40 ↔ matched check_db1269d466ad_40 e :=
  branch_iff check_db1269d466ad_40 e
example : tests check_db1269d466ad_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十一条（节选）　除法律、法规另有规定外，地方各级人民政府和有关部门签发的电子证照应当向电子证照库实时归集。
另有规定例外核对
-/
def check_db1269d466ad_41 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，地方各级人民政府和有关部门签发的电子证照应当向电子证照库实时归集", .law, [.regulation], false⟩
theorem rule_db1269d466ad_41 (e : Evidence) :
    review check_db1269d466ad_41 e = branch check_db1269d466ad_41 ↔ matched check_db1269d466ad_41 e :=
  branch_iff check_db1269d466ad_41 e
example : tests check_db1269d466ad_41 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十二条（节选）　法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_db1269d466ad_42 : Rule :=
  ⟨"", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_db1269d466ad_42 (e : Evidence) :
    review check_db1269d466ad_42 e = branch check_db1269d466ad_42 ↔ matched check_db1269d466ad_42 e :=
  branch_iff check_db1269d466ad_42 e
example : tests check_db1269d466ad_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十六条（节选）　确需采取普遍停产、停业措施的，应当履行报批手续，并合理确定实施范围和期限，提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_db1269d466ad_66 : Rule :=
  ⟨"确需采取普遍停产、停业措施的，应当履行报批手续，并合理确定实施范围和期限，提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_db1269d466ad_66 (e : Evidence) :
    review check_db1269d466ad_66 e = branch check_db1269d466ad_66 ↔ matched check_db1269d466ad_66 e :=
  branch_iff check_db1269d466ad_66 e
example : tests check_db1269d466ad_66 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十八条（节选）　除法律、行政法规另有规定外，电子证照以及加盖电子印章的电子材料，可以作为办理政务服务事项的依据。
另有规定例外核对
-/
def check_7f9882335c0b_18 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，电子证照以及加盖电子印章的电子材料，可以作为办理政务服务事项的依据", .law, [.administrative], false⟩
theorem rule_7f9882335c0b_18 (e : Evidence) :
    review check_7f9882335c0b_18 e = branch check_7f9882335c0b_18 ↔ matched check_7f9882335c0b_18 e :=
  branch_iff check_7f9882335c0b_18 e
example : tests check_7f9882335c0b_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_7f9882335c0b_42 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_7f9882335c0b_42 (e : Evidence) :
    review check_7f9882335c0b_42 e = branch check_7f9882335c0b_42 ↔ matched check_7f9882335c0b_42 e :=
  branch_iff check_7f9882335c0b_42 e
example : tests check_7f9882335c0b_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_31fb58e69907_38 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_31fb58e69907_38 (e : Evidence) :
    review check_31fb58e69907_38 e = branch check_31fb58e69907_38 ↔ matched check_31fb58e69907_38 e :=
  branch_iff check_31fb58e69907_38 e
example : tests check_31fb58e69907_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，按照其规定执行。
另有规定援引核对
-/
def check_fc8eb89f6135_41 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、法规已有处罚规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_fc8eb89f6135_41 (e : Evidence) :
    review check_fc8eb89f6135_41 e = branch check_fc8eb89f6135_41 ↔ matched check_fc8eb89f6135_41 e :=
  branch_iff check_fc8eb89f6135_41 e
example : tests check_fc8eb89f6135_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十一条（节选）　承包期内，发包方不得收回承包地，不得调整承包地，法律另有规定的除外。
另有规定例外核对
-/
def check_39d80c234802_11 : Rule :=
  ⟨"承包期内，发包方不得收回承包地，不得调整承包地，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_39d80c234802_11 (e : Evidence) :
    review check_39d80c234802_11 e = branch check_39d80c234802_11 ↔ matched check_39d80c234802_11 e :=
  branch_iff check_39d80c234802_11 e
example : tests check_39d80c234802_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第二十六条（节选）　双方另有约定的，从其约定。
另有约定援引核对
-/
def check_8878110c6bcf_26 : Rule :=
  ⟨"", "双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_8878110c6bcf_26 (e : Evidence) :
    review check_8878110c6bcf_26 e = branch check_8878110c6bcf_26 ↔ matched check_8878110c6bcf_26 e :=
  branch_iff check_8878110c6bcf_26 e
example : tests check_8878110c6bcf_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第二条（节选）　国家另有规定的，依照其规定。
另有规定援引核对
-/
def check_76758f2bcbd7_2 : Rule :=
  ⟨"", "国家另有规定", "的，依照其规定", .state, [], true⟩
theorem rule_76758f2bcbd7_2 (e : Evidence) :
    review check_76758f2bcbd7_2 e = branch check_76758f2bcbd7_2 ↔ matched check_76758f2bcbd7_2 e :=
  branch_iff check_76758f2bcbd7_2 e
example : tests check_76758f2bcbd7_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第六十二条（节选）　除法律、行政法规另有规定外，本条例规定的行政处罚，由省、设区的市地方金融监督管理部门根据职责划分具体实施。
另有规定例外核对
-/
def check_76758f2bcbd7_62 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，本条例规定的行政处罚，由省、设区的市地方金融监督管理部门根据职责划分具体实施", .law, [.administrative], false⟩
theorem rule_76758f2bcbd7_62 (e : Evidence) :
    review check_76758f2bcbd7_62 e = branch check_76758f2bcbd7_62 ↔ matched check_76758f2bcbd7_62 e :=
  branch_iff check_76758f2bcbd7_62 e
example : tests check_76758f2bcbd7_62 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二十三条（节选）　在交付该房屋时，预售人负有保证第三人不得向预购人就该房屋及其占用范围内的土地使用权主张任何权利的义务，但法律另有规定的除外。
另有规定例外核对
-/
def check_6f9de4c4238f_23 : Rule :=
  ⟨"在交付该房屋时，预售人负有保证第三人不得向预购人就该房屋及其占用范围内的土地使用权主张任何权利的义务，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_6f9de4c4238f_23 (e : Evidence) :
    review check_6f9de4c4238f_23 e = branch check_6f9de4c4238f_23 ↔ matched check_6f9de4c4238f_23 e :=
  branch_iff check_6f9de4c4238f_23 e
example : tests check_6f9de4c4238f_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三十三条（节选）　当事人另有约定的，从其约定。
另有约定援引核对
-/
def check_6f9de4c4238f_33 : Rule :=
  ⟨"", "当事人另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_6f9de4c4238f_33 (e : Evidence) :
    review check_6f9de4c4238f_33 e = branch check_6f9de4c4238f_33 ↔ matched check_6f9de4c4238f_33 e :=
  branch_iff check_6f9de4c4238f_33 e
example : tests check_6f9de4c4238f_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十三条（节选）　除国家另有规定外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准。
另有规定例外核对
-/
def check_d09616cdb5f5_33 : Rule :=
  ⟨"除", "国家另有规定", "外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准", .state, [], false⟩
theorem rule_d09616cdb5f5_33 (e : Evidence) :
    review check_d09616cdb5f5_33 e = branch check_d09616cdb5f5_33 ↔ matched check_d09616cdb5f5_33 e :=
  branch_iff check_d09616cdb5f5_33 e
example : tests check_d09616cdb5f5_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第七十五条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_003a0d56f5bc_75 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_003a0d56f5bc_75 (e : Evidence) :
    review check_003a0d56f5bc_75 e = branch check_003a0d56f5bc_75 ↔ matched check_003a0d56f5bc_75 e :=
  branch_iff check_003a0d56f5bc_75 e
example : tests check_003a0d56f5bc_75 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十一条（节选）　双方另有约定的，从其约定。
另有约定援引核对
-/
def check_1b8f62231854_11 : Rule :=
  ⟨"", "双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_1b8f62231854_11 (e : Evidence) :
    review check_1b8f62231854_11 e = branch check_1b8f62231854_11 ↔ matched check_1b8f62231854_11 e :=
  branch_iff check_1b8f62231854_11 e
example : tests check_1b8f62231854_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十六条（节选）　法律、行政法规对行使行政处罚权的机关另有规定的，从其规定。
另有规定援引核对
-/
def check_afb0a8326d07_26 : Rule :=
  ⟨"", "法律、行政法规对行使行政处罚权的机关另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_afb0a8326d07_26 (e : Evidence) :
    review check_afb0a8326d07_26 e = branch check_afb0a8326d07_26 ↔ matched check_afb0a8326d07_26 e :=
  branch_iff check_afb0a8326d07_26 e
example : tests check_afb0a8326d07_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第四十八条（节选）　除法律、行政法规另有规定外，电子证照以及加盖电子印章的电子材料，可以作为办理政务服务事项的依据。
另有规定例外核对
-/
def check_fbaa91550a49_48 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，电子证照以及加盖电子印章的电子材料，可以作为办理政务服务事项的依据", .law, [.administrative], false⟩
theorem rule_fbaa91550a49_48 (e : Evidence) :
    review check_fbaa91550a49_48 e = branch check_fbaa91550a49_48 ↔ matched check_fbaa91550a49_48 e :=
  branch_iff check_fbaa91550a49_48 e
example : tests check_fbaa91550a49_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第六十九条（节选）　违反本条例规定的行为，本条例未规定处罚，但法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_744ed1c0d3b9_69 : Rule :=
  ⟨"违反本条例规定的行为，本条例未规定处罚，但", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_744ed1c0d3b9_69 (e : Evidence) :
    review check_744ed1c0d3b9_69 e = branch check_744ed1c0d3b9_69 ↔ matched check_744ed1c0d3b9_69 e :=
  branch_iff check_744ed1c0d3b9_69 e
example : tests check_744ed1c0d3b9_69 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十三条（节选）　未经未成年人、未成年人父母或者其他监护人的同意，不得收集、使用未成年人的隐私，但法律另有规定的除外。
另有规定例外核对
-/
def check_46d6ebc11c89_43 : Rule :=
  ⟨"未经未成年人、未成年人父母或者其他监护人的同意，不得收集、使用未成年人的隐私，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_46d6ebc11c89_43 (e : Evidence) :
    review check_46d6ebc11c89_43 e = branch check_46d6ebc11c89_43 ↔ matched check_46d6ebc11c89_43 e :=
  branch_iff check_46d6ebc11c89_43 e
example : tests check_46d6ebc11c89_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二条（节选）　国家对烈士、军人、宗教教职人员、港澳台居民、华侨和外国人的殡葬活动及其管理另有规定的，从其规定。
另有规定援引核对
-/
def check_13b1277af2ef_2 : Rule :=
  ⟨"", "国家对烈士、军人、宗教教职人员、港澳台居民、华侨和外国人的殡葬活动及其管理另有规定", "的，从其规定", .state, [], true⟩
theorem rule_13b1277af2ef_2 (e : Evidence) :
    review check_13b1277af2ef_2 e = branch check_13b1277af2ef_2 ↔ matched check_13b1277af2ef_2 e :=
  branch_iff check_13b1277af2ef_2 e
example : tests check_13b1277af2ef_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第七十条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制民营经济组织及其经营者参加评比表彰、创建示范、达标、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织及其经营者收费或者变相收费。
另有规定例外核对
-/
def check_4db926376db4_70 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制民营经济组织及其经营者参加评比表彰、创建示范、达标、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织及其经营者收费或者变相收费", .law, [.regulation], false⟩
theorem rule_4db926376db4_70 (e : Evidence) :
    review check_4db926376db4_70 e = branch check_4db926376db4_70 ↔ matched check_4db926376db4_70 e :=
  branch_iff check_4db926376db4_70 e
example : tests check_4db926376db4_70 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十五条（节选）　航道通航条件影响评价材料应当按照国家和省有关规定，报送相关交通运输主管部门审核，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_cea0c0e1bcaa_25 : Rule :=
  ⟨"航道通航条件影响评价材料应当按照国家和省有关规定，报送相关交通运输主管部门审核，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cea0c0e1bcaa_25 (e : Evidence) :
    review check_cea0c0e1bcaa_25 e = branch check_cea0c0e1bcaa_25 ↔ matched check_cea0c0e1bcaa_25 e :=
  branch_iff check_cea0c0e1bcaa_25 e
example : tests check_cea0c0e1bcaa_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_32614bfcebe5_48 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_32614bfcebe5_48 (e : Evidence) :
    review check_32614bfcebe5_48 e = branch check_32614bfcebe5_48 ↔ matched check_32614bfcebe5_48 e :=
  branch_iff check_32614bfcebe5_48 e
example : tests check_32614bfcebe5_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第六十三条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_c6c452e0011e_63 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_c6c452e0011e_63 (e : Evidence) :
    review check_c6c452e0011e_63 e = branch check_c6c452e0011e_63 ↔ matched check_c6c452e0011e_63 e :=
  branch_iff check_c6c452e0011e_63 e
example : tests check_c6c452e0011e_63 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二条（节选）　法律、行政法规对征信、企业信息公示等另有规定的，从其规定。
另有规定援引核对
-/
def check_1e7b9c7ee0a1_2 : Rule :=
  ⟨"", "法律、行政法规对征信、企业信息公示等另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_1e7b9c7ee0a1_2 (e : Evidence) :
    review check_1e7b9c7ee0a1_2 e = branch check_1e7b9c7ee0a1_2 ↔ matched check_1e7b9c7ee0a1_2 e :=
  branch_iff check_1e7b9c7ee0a1_2 e
example : tests check_1e7b9c7ee0a1_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十四条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_1ee820d50066_84 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_1ee820d50066_84 (e : Evidence) :
    review check_1ee820d50066_84 e = branch check_1ee820d50066_84 ↔ matched check_1ee820d50066_84 e :=
  branch_iff check_1ee820d50066_84 e
example : tests check_1ee820d50066_84 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第二十四条（节选）　除法律另有规定外，不得违背本人意志进行确定其是否患有精神障碍的医学检查。
另有规定例外核对
-/
def check_ac36e71ba5c1_24 : Rule :=
  ⟨"除", "法律另有规定", "外，不得违背本人意志进行确定其是否患有精神障碍的医学检查", .law, [], false⟩
theorem rule_ac36e71ba5c1_24 (e : Evidence) :
    review check_ac36e71ba5c1_24 e = branch check_ac36e71ba5c1_24 ↔ matched check_ac36e71ba5c1_24 e :=
  branch_iff check_ac36e71ba5c1_24 e
example : tests check_ac36e71ba5c1_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b65dfe32da79_57 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b65dfe32da79_57 (e : Evidence) :
    review check_b65dfe32da79_57 e = branch check_b65dfe32da79_57 ↔ matched check_b65dfe32da79_57 e :=
  branch_iff check_b65dfe32da79_57 e
example : tests check_b65dfe32da79_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十三条（节选）　实行综合行政执法的机构应当以所属行政机关的名义对外行使行政职权，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_9058c6e11002_13 : Rule :=
  ⟨"实行综合行政执法的机构应当以所属行政机关的名义对外行使行政职权，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9058c6e11002_13 (e : Evidence) :
    review check_9058c6e11002_13 e = branch check_9058c6e11002_13 ↔ matched check_9058c6e11002_13 e :=
  branch_iff check_9058c6e11002_13 e
example : tests check_9058c6e11002_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十六条（节选）　行政决定应当公开，法律、法规、规章另有规定的除外。
另有规定例外核对
-/
def check_9058c6e11002_46 : Rule :=
  ⟨"行政决定应当公开，", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_9058c6e11002_46 (e : Evidence) :
    review check_9058c6e11002_46 e = branch check_9058c6e11002_46 ↔ matched check_9058c6e11002_46 e :=
  branch_iff check_9058c6e11002_46 e
example : tests check_9058c6e11002_46 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十条（节选）　行政协议应当以书面形式签订，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_9058c6e11002_120 : Rule :=
  ⟨"行政协议应当以书面形式签订，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9058c6e11002_120 (e : Evidence) :
    review check_9058c6e11002_120 e = branch check_9058c6e11002_120 ↔ matched check_9058c6e11002_120 e :=
  branch_iff check_9058c6e11002_120 e
example : tests check_9058c6e11002_120 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十八条（节选）　除法律另有规定外，县级以上地方一级人民政府只保留一个行政复议机关，由本级人民政府统一行使行政复议职责。
另有规定例外核对
-/
def check_9058c6e11002_148 : Rule :=
  ⟨"除", "法律另有规定", "外，县级以上地方一级人民政府只保留一个行政复议机关，由本级人民政府统一行使行政复议职责", .law, [], false⟩
theorem rule_9058c6e11002_148 (e : Evidence) :
    review check_9058c6e11002_148 e = branch check_9058c6e11002_148 ↔ matched check_9058c6e11002_148 e :=
  branch_iff check_9058c6e11002_148 e
example : tests check_9058c6e11002_148 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
