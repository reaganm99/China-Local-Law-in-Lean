import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十五条（节选）　除法律、法规另有规定外，法定检验检测机构对同一批次产品依法作出的检验、检测结论或者鉴定结果，有关行政机关应当直接采用。
另有规定例外核对
-/
def check_369c706ad985_15 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，法定检验检测机构对同一批次产品依法作出的检验、检测结论或者鉴定结果，有关行政机关应当直接采用", .law, [.regulation], false⟩
theorem rule_369c706ad985_15 (e : Evidence) :
    review check_369c706ad985_15 e = branch check_369c706ad985_15 ↔ matched check_369c706ad985_15 e :=
  branch_iff check_369c706ad985_15 e
example : tests check_369c706ad985_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十六条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费。
另有规定例外核对
-/
def check_6c39065599ce_16 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费", .law, [.regulation], false⟩
theorem rule_6c39065599ce_16 (e : Evidence) :
    review check_6c39065599ce_16 e = branch check_6c39065599ce_16 ↔ matched check_6c39065599ce_16 e :=
  branch_iff check_6c39065599ce_16 e
example : tests check_6c39065599ce_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十条（节选）　行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_6c39065599ce_20 : Rule :=
  ⟨"行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_6c39065599ce_20 (e : Evidence) :
    review check_6c39065599ce_20 e = branch check_6c39065599ce_20 ↔ matched check_6c39065599ce_20 e :=
  branch_iff check_6c39065599ce_20 e
example : tests check_6c39065599ce_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十五条（节选）　除法律、法规、规章另有规定外，同一部门对市场主体实施的多项执法检查，应当合并进行。
另有规定例外核对
-/
def check_6c39065599ce_45 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，同一部门对市场主体实施的多项执法检查，应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_6c39065599ce_45 (e : Evidence) :
    review check_6c39065599ce_45 e = branch check_6c39065599ce_45 ↔ matched check_6c39065599ce_45 e :=
  branch_iff check_6c39065599ce_45 e
example : tests check_6c39065599ce_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十八条（节选）　在本省行政区域内的外国人、无国籍人、外国组织可以参照本条例规定接受公共法律服务，但是，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_ff516fa19743_48 : Rule :=
  ⟨"在本省行政区域内的外国人、无国籍人、外国组织可以参照本条例规定接受公共法律服务，但是，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_ff516fa19743_48 (e : Evidence) :
    review check_ff516fa19743_48 e = branch check_ff516fa19743_48 ↔ matched check_ff516fa19743_48 e :=
  branch_iff check_ff516fa19743_48 e
example : tests check_ff516fa19743_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十八条（节选）　法律、法规另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_f1aa2e44d4e4_48 : Rule :=
  ⟨"", "法律、法规另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f1aa2e44d4e4_48 (e : Evidence) :
    review check_f1aa2e44d4e4_48 e = branch check_f1aa2e44d4e4_48 ↔ matched check_f1aa2e44d4e4_48 e :=
  branch_iff check_f1aa2e44d4e4_48 e
example : tests check_f1aa2e44d4e4_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十五条（节选）　对违反本条例的行为，法律、行政法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_ad20becafe1b_45 : Rule :=
  ⟨"对违反本条例的行为，", "法律、行政法规已有处理规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_ad20becafe1b_45 (e : Evidence) :
    review check_ad20becafe1b_45 e = branch check_ad20becafe1b_45 ↔ matched check_ad20becafe1b_45 e :=
  branch_iff check_ad20becafe1b_45 e
example : tests check_ad20becafe1b_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十四条（节选）　国家另有规定的从其规定。
另有规定援引核对
-/
def check_f9bad2dc8c42_14 : Rule :=
  ⟨"", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_f9bad2dc8c42_14 (e : Evidence) :
    review check_f9bad2dc8c42_14 e = branch check_f9bad2dc8c42_14 ↔ matched check_f9bad2dc8c42_14 e :=
  branch_iff check_f9bad2dc8c42_14 e
example : tests check_f9bad2dc8c42_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十七条（节选）　包销期满未销售的商品房，由商品房承销机构按照合同约定的包销价格购买，当事人另有约定的除外。
另有约定例外核对
-/
def check_7ee3cbba4920_17 : Rule :=
  ⟨"包销期满未销售的商品房，由商品房承销机构按照合同约定的包销价格购买，", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_7ee3cbba4920_17 (e : Evidence) :
    review check_7ee3cbba4920_17 e = branch check_7ee3cbba4920_17 ↔ matched check_7ee3cbba4920_17 e :=
  branch_iff check_7ee3cbba4920_17 e
example : tests check_7ee3cbba4920_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十七条（节选）　销售住宅商品房，按照套内建筑面积或者按套计价结算，当事人另有约定的除外。
另有约定例外核对
-/
def check_7ee3cbba4920_27 : Rule :=
  ⟨"销售住宅商品房，按照套内建筑面积或者按套计价结算，", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_7ee3cbba4920_27 (e : Evidence) :
    review check_7ee3cbba4920_27 e = branch check_7ee3cbba4920_27 ↔ matched check_7ee3cbba4920_27 e :=
  branch_iff check_7ee3cbba4920_27 e
example : tests check_7ee3cbba4920_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十条（节选）　当事人双方另有约定的，从其约定。
另有约定援引核对
-/
def check_7ee3cbba4920_30 : Rule :=
  ⟨"", "当事人双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_7ee3cbba4920_30 (e : Evidence) :
    review check_7ee3cbba4920_30 e = branch check_7ee3cbba4920_30 ↔ matched check_7ee3cbba4920_30 e :=
  branch_iff check_7ee3cbba4920_30 e
example : tests check_7ee3cbba4920_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十六条（节选）　当事人双方另有约定的，从其约定。
另有约定援引核对
-/
def check_7ee3cbba4920_36 : Rule :=
  ⟨"", "当事人双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_7ee3cbba4920_36 (e : Evidence) :
    review check_7ee3cbba4920_36 e = branch check_7ee3cbba4920_36 ↔ matched check_7ee3cbba4920_36 e :=
  branch_iff check_7ee3cbba4920_36 e
example : tests check_7ee3cbba4920_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第二十六条（节选）　对违反本条例的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_68e7e3060abe_26 : Rule :=
  ⟨"对违反本条例的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_68e7e3060abe_26 (e : Evidence) :
    review check_68e7e3060abe_26 e = branch check_68e7e3060abe_26 ↔ matched check_68e7e3060abe_26 e :=
  branch_iff check_68e7e3060abe_26 e
example : tests check_68e7e3060abe_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_64e2ab4459f9_13 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_64e2ab4459f9_13 (e : Evidence) :
    review check_64e2ab4459f9_13 e = branch check_64e2ab4459f9_13 ↔ matched check_64e2ab4459f9_13 e :=
  branch_iff check_64e2ab4459f9_13 e
example : tests check_64e2ab4459f9_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第六十四条（节选）　对违反本条例的行为，法律、法规对责任追究已有规定的，适用其规定。
另有规定援引核对
-/
def check_9c7edd3960be_64 : Rule :=
  ⟨"对违反本条例的行为，", "法律、法规对责任追究已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9c7edd3960be_64 (e : Evidence) :
    review check_9c7edd3960be_64 e = branch check_9c7edd3960be_64 ↔ matched check_9c7edd3960be_64 e :=
  branch_iff check_9c7edd3960be_64 e
example : tests check_9c7edd3960be_64 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第十七条（节选）　除法律、行政法规另有规定外，公共数据提供单位不得重复收集能够通过共享方式获取的公共数据。
另有规定例外核对
-/
def check_039a7bf182e0_17 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，公共数据提供单位不得重复收集能够通过共享方式获取的公共数据", .law, [.administrative], false⟩
theorem rule_039a7bf182e0_17 (e : Evidence) :
    review check_039a7bf182e0_17 e = branch check_039a7bf182e0_17 ↔ matched check_039a7bf182e0_17 e :=
  branch_iff check_039a7bf182e0_17 e
example : tests check_039a7bf182e0_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第二十七条（节选）　除法律、行政法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。
另有规定例外核对
-/
def check_039a7bf182e0_27 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据", .law, [.administrative], false⟩
theorem rule_039a7bf182e0_27 (e : Evidence) :
    review check_039a7bf182e0_27 e = branch check_039a7bf182e0_27 ↔ matched check_039a7bf182e0_27 e :=
  branch_iff check_039a7bf182e0_27 e
example : tests check_039a7bf182e0_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二条（节选）　法律法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_f2944509df6c_2 : Rule :=
  ⟨"", "法律法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f2944509df6c_2 (e : Evidence) :
    review check_f2944509df6c_2 e = branch check_f2944509df6c_2 ↔ matched check_f2944509df6c_2 e :=
  branch_iff check_f2944509df6c_2 e
example : tests check_f2944509df6c_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十二条（节选）　安全生产监督检查应当采取随机抽取检查对象、随机选派检查人员的抽查方式进行，国家对重点行业、领域另有规定的除外。
另有规定例外核对
-/
def check_f2944509df6c_42 : Rule :=
  ⟨"安全生产监督检查应当采取随机抽取检查对象、随机选派检查人员的抽查方式进行，", "国家对重点行业、领域另有规定", "的除外", .state, [], false⟩
theorem rule_f2944509df6c_42 (e : Evidence) :
    review check_f2944509df6c_42 e = branch check_f2944509df6c_42 ↔ matched check_f2944509df6c_42 e :=
  branch_iff check_f2944509df6c_42 e
example : tests check_f2944509df6c_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十三条（节选）　地上附着物和青苗等的补偿费用归其所有权人，合同另有约定的，按照其约定。
另有约定援引核对
-/
def check_8d42223c7d3d_23 : Rule :=
  ⟨"地上附着物和青苗等的补偿费用归其所有权人，", "合同另有约定", "的，按照其约定", .agreement, [], true⟩
theorem rule_8d42223c7d3d_23 (e : Evidence) :
    review check_8d42223c7d3d_23 e = branch check_8d42223c7d3d_23 ↔ matched check_8d42223c7d3d_23 e :=
  branch_iff check_8d42223c7d3d_23 e
example : tests check_8d42223c7d3d_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十六条（节选）　在自然保护地、野生动物特别保护区、禁猎（渔）区和禁猎（渔）期内，禁止猎捕和进行其他妨碍野生动物生息繁衍的活动，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4f44749c8740_16 : Rule :=
  ⟨"在自然保护地、野生动物特别保护区、禁猎（渔）区和禁猎（渔）期内，禁止猎捕和进行其他妨碍野生动物生息繁衍的活动，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4f44749c8740_16 (e : Evidence) :
    review check_4f44749c8740_16 e = branch check_4f44749c8740_16 ↔ matched check_4f44749c8740_16 e :=
  branch_iff check_4f44749c8740_16 e
example : tests check_4f44749c8740_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十八条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_472da91e071c_18 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_472da91e071c_18 (e : Evidence) :
    review check_472da91e071c_18 e = branch check_472da91e071c_18 ↔ matched check_472da91e071c_18 e :=
  branch_iff check_472da91e071c_18 e
example : tests check_472da91e071c_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第六十三条（节选）　对违反本条例的行为，法律、行政法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_09bd5585ebde_63 : Rule :=
  ⟨"对违反本条例的行为，", "法律、行政法规已有处理规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_09bd5585ebde_63 (e : Evidence) :
    review check_09bd5585ebde_63 e = branch check_09bd5585ebde_63 ↔ matched check_09bd5585ebde_63 e :=
  branch_iff check_09bd5585ebde_63 e
example : tests check_09bd5585ebde_63 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十二条（节选）　除法律、法规另有规定外，任何单位和个人不得擅自研制、生产、进口、销售、设置或者使用无线电干扰设备。
另有规定例外核对
-/
def check_64bbfdf49564_32 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得擅自研制、生产、进口、销售、设置或者使用无线电干扰设备", .law, [.regulation], false⟩
theorem rule_64bbfdf49564_32 (e : Evidence) :
    review check_64bbfdf49564_32 e = branch check_64bbfdf49564_32 ↔ matched check_64bbfdf49564_32 e :=
  branch_iff check_64bbfdf49564_32 e
example : tests check_64bbfdf49564_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五十六条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织收费或者变相收费。
另有规定例外核对
-/
def check_84990a8038d7_56 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织收费或者变相收费", .law, [.regulation], false⟩
theorem rule_84990a8038d7_56 (e : Evidence) :
    review check_84990a8038d7_56 e = branch check_84990a8038d7_56 ↔ matched check_84990a8038d7_56 e :=
  branch_iff check_84990a8038d7_56 e
example : tests check_84990a8038d7_56 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第三条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_be091daf549b_3 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_be091daf549b_3 (e : Evidence) :
    review check_be091daf549b_3 e = branch check_be091daf549b_3 ↔ matched check_be091daf549b_3 e :=
  branch_iff check_be091daf549b_3 e
example : tests check_be091daf549b_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十七条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8979e7549857_57 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8979e7549857_57 (e : Evidence) :
    review check_8979e7549857_57 e = branch check_8979e7549857_57 ↔ matched check_8979e7549857_57 e :=
  branch_iff check_8979e7549857_57 e
example : tests check_8979e7549857_57 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十一条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_c2914e3a6f34_21 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_c2914e3a6f34_21 (e : Evidence) :
    review check_c2914e3a6f34_21 e = branch check_c2914e3a6f34_21 ↔ matched check_c2914e3a6f34_21 e :=
  branch_iff check_c2914e3a6f34_21 e
example : tests check_c2914e3a6f34_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十八条（节选）　除国家另有规定外，单船水路运输经营者以及不具备船舶检验机构核定的抗七级风性能的船舶，不得从事国际、省际旅客运输。
另有规定例外核对
-/
def check_be691cf34257_48 : Rule :=
  ⟨"除", "国家另有规定", "外，单船水路运输经营者以及不具备船舶检验机构核定的抗七级风性能的船舶，不得从事国际、省际旅客运输", .state, [], false⟩
theorem rule_be691cf34257_48 (e : Evidence) :
    review check_be691cf34257_48 e = branch check_be691cf34257_48 ↔ matched check_be691cf34257_48 e :=
  branch_iff check_be691cf34257_48 e
example : tests check_be691cf34257_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第二十八条（节选）　对违反本条例的其他行为，法律、行政法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_a3551adf0959_28 : Rule :=
  ⟨"对违反本条例的其他行为，", "法律、行政法规已有处理规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_a3551adf0959_28 (e : Evidence) :
    review check_a3551adf0959_28 e = branch check_a3551adf0959_28 ↔ matched check_a3551adf0959_28 e :=
  branch_iff check_a3551adf0959_28 e
example : tests check_a3551adf0959_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十条（节选）　除法律另有规定外，原批准用海的人民政府应当批准续期。
另有规定例外核对
-/
def check_26f07fd0c6c7_30 : Rule :=
  ⟨"除", "法律另有规定", "外，原批准用海的人民政府应当批准续期", .law, [], false⟩
theorem rule_26f07fd0c6c7_30 (e : Evidence) :
    review check_26f07fd0c6c7_30 e = branch check_26f07fd0c6c7_30 ↔ matched check_26f07fd0c6c7_30 e :=
  branch_iff check_26f07fd0c6c7_30 e
example : tests check_26f07fd0c6c7_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第十二条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_b88a6d440bb4_12 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_b88a6d440bb4_12 (e : Evidence) :
    review check_b88a6d440bb4_12 e = branch check_b88a6d440bb4_12 ↔ matched check_b88a6d440bb4_12 e :=
  branch_iff check_b88a6d440bb4_12 e
example : tests check_b88a6d440bb4_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八十一条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，依照其规定执行；
另有规定援引核对
-/
def check_4a45af942e52_81 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_4a45af942e52_81 (e : Evidence) :
    review check_4a45af942e52_81 e = branch check_4a45af942e52_81 ↔ matched check_4a45af942e52_81 e :=
  branch_iff check_4a45af942e52_81 e
example : tests check_4a45af942e52_81 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十二条（节选）　除法律、行政法规另有规定外，单位可以与职务知识产权的完成人就知识产权归属、转移转化和收益等进行约定。
另有规定例外核对
-/
def check_b7e696fad17c_12 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，单位可以与职务知识产权的完成人就知识产权归属、转移转化和收益等进行约定", .law, [.administrative], false⟩
theorem rule_b7e696fad17c_12 (e : Evidence) :
    review check_b7e696fad17c_12 e = branch check_b7e696fad17c_12 ↔ matched check_b7e696fad17c_12 e :=
  branch_iff check_b7e696fad17c_12 e
example : tests check_b7e696fad17c_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十条（节选）　自然人的公共信用信息可以通过授权查询、政务共享的方式披露，不得公开公示，国家另有规定的除外。
另有规定例外核对
-/
def check_f9a29fdd18d4_20 : Rule :=
  ⟨"自然人的公共信用信息可以通过授权查询、政务共享的方式披露，不得公开公示，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_f9a29fdd18d4_20 (e : Evidence) :
    review check_f9a29fdd18d4_20 e = branch check_f9a29fdd18d4_20 ↔ matched check_f9a29fdd18d4_20 e :=
  branch_iff check_f9a29fdd18d4_20 e
example : tests check_f9a29fdd18d4_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第十七条（节选）　除法律、行政法规另有规定外，单位可以与职务科技成果完成人就科技成果归属、转移转化和收益等进行约定。
另有规定例外核对
-/
def check_4b91f803c4ce_17 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，单位可以与职务科技成果完成人就科技成果归属、转移转化和收益等进行约定", .law, [.administrative], false⟩
theorem rule_4b91f803c4ce_17 (e : Evidence) :
    review check_4b91f803c4ce_17 e = branch check_4b91f803c4ce_17 ↔ matched check_4b91f803c4ce_17 e :=
  branch_iff check_4b91f803c4ce_17 e
example : tests check_4b91f803c4ce_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三十八条（节选）　非营利性养老机构，经有关部门认定同意变更为营利性养老机构的，其养老服务设施建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e3e16226b9ab_38 : Rule :=
  ⟨"非营利性养老机构，经有关部门认定同意变更为营利性养老机构的，其养老服务设施建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e3e16226b9ab_38 (e : Evidence) :
    review check_e3e16226b9ab_38 e = branch check_e3e16226b9ab_38 ↔ matched check_e3e16226b9ab_38 e :=
  branch_iff check_e3e16226b9ab_38 e
example : tests check_e3e16226b9ab_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二条（节选）　法律、行政法规对流域水资源节约利用和管理另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_227739402b9a_2 : Rule :=
  ⟨"", "法律、行政法规对流域水资源节约利用和管理另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_227739402b9a_2 (e : Evidence) :
    review check_227739402b9a_2 e = branch check_227739402b9a_2 ↔ matched check_227739402b9a_2 e :=
  branch_iff check_227739402b9a_2 e
example : tests check_227739402b9a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十八条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_db26ec271489_18 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_db26ec271489_18 (e : Evidence) :
    review check_db26ec271489_18 e = branch check_db26ec271489_18 ↔ matched check_db26ec271489_18 e :=
  branch_iff check_db26ec271489_18 e
example : tests check_db26ec271489_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第五条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_31db93e940da_5 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_31db93e940da_5 (e : Evidence) :
    review check_31db93e940da_5 e = branch check_31db93e940da_5 ↔ matched check_31db93e940da_5 e :=
  branch_iff check_31db93e940da_5 e
example : tests check_31db93e940da_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第四条（节选）　县级以上人民政府对设立在本行政区域内实行垂直领导的行政执法部门的行政执法行为进行监督，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_127d0f78f220_4 : Rule :=
  ⟨"县级以上人民政府对设立在本行政区域内实行垂直领导的行政执法部门的行政执法行为进行监督，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_127d0f78f220_4 (e : Evidence) :
    review check_127d0f78f220_4 e = branch check_127d0f78f220_4 ↔ matched check_127d0f78f220_4 e :=
  branch_iff check_127d0f78f220_4 e
example : tests check_127d0f78f220_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十条（节选）　除法律、行政法规对行政执法人员的证件另有规定外，行政执法人员应当使用省人民政府统一颁发的行政执法证件。
另有规定例外核对
-/
def check_127d0f78f220_10 : Rule :=
  ⟨"除", "法律、行政法规对行政执法人员的证件另有规定", "外，行政执法人员应当使用省人民政府统一颁发的行政执法证件", .law, [.administrative], false⟩
theorem rule_127d0f78f220_10 (e : Evidence) :
    review check_127d0f78f220_10 e = branch check_127d0f78f220_10 ↔ matched check_127d0f78f220_10 e :=
  branch_iff check_127d0f78f220_10 e
example : tests check_127d0f78f220_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十四条（节选）　对违反本条例的其他行为，法律、法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_0e08a8f891a9_44 : Rule :=
  ⟨"对违反本条例的其他行为，", "法律、法规已有处理规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_0e08a8f891a9_44 (e : Evidence) :
    review check_0e08a8f891a9_44 e = branch check_0e08a8f891a9_44 ↔ matched check_0e08a8f891a9_44 e :=
  branch_iff check_0e08a8f891a9_44 e
example : tests check_0e08a8f891a9_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_cd437c1825a7_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cd437c1825a7_2 (e : Evidence) :
    review check_cd437c1825a7_2 e = branch check_cd437c1825a7_2 ↔ matched check_cd437c1825a7_2 e :=
  branch_iff check_cd437c1825a7_2 e
example : tests check_cd437c1825a7_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第八条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_9086c9792e3b_8 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_9086c9792e3b_8 (e : Evidence) :
    review check_9086c9792e3b_8 e = branch check_9086c9792e3b_8 ↔ matched check_9086c9792e3b_8 e :=
  branch_iff check_9086c9792e3b_8 e
example : tests check_9086c9792e3b_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第五条（节选）　除法律另有规定外，任何组织或者个人不得以任何理由检查、扣留邮件。
另有规定例外核对
-/
def check_e6384622f691_5 : Rule :=
  ⟨"除", "法律另有规定", "外，任何组织或者个人不得以任何理由检查、扣留邮件", .law, [], false⟩
theorem rule_e6384622f691_5 (e : Evidence) :
    review check_e6384622f691_5 e = branch check_e6384622f691_5 ↔ matched check_e6384622f691_5 e :=
  branch_iff check_e6384622f691_5 e
example : tests check_e6384622f691_5 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第六十五条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_643007594580_65 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_643007594580_65 (e : Evidence) :
    review check_643007594580_65 e = branch check_643007594580_65 ↔ matched check_643007594580_65 e :=
  branch_iff check_643007594580_65 e
example : tests check_643007594580_65 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第七十一条（节选）　对违反本条例的行为，法律、法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_b9015641e74c_71 : Rule :=
  ⟨"对违反本条例的行为，", "法律、法规已有处理规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b9015641e74c_71 (e : Evidence) :
    review check_b9015641e74c_71 e = branch check_b9015641e74c_71 ↔ matched check_b9015641e74c_71 e :=
  branch_iff check_b9015641e74c_71 e
example : tests check_b9015641e74c_71 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十五条（节选）　但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_39e54b726faf_25 : Rule :=
  ⟨"但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_39e54b726faf_25 (e : Evidence) :
    review check_39e54b726faf_25 e = branch check_39e54b726faf_25 ↔ matched check_39e54b726faf_25 e :=
  branch_iff check_39e54b726faf_25 e
example : tests check_39e54b726faf_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十八条（节选）　保税港区与境外之间进出的货物，不实行进出口配额、许可证件管理，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_39e54b726faf_28 : Rule :=
  ⟨"保税港区与境外之间进出的货物，不实行进出口配额、许可证件管理，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_39e54b726faf_28 (e : Evidence) :
    review check_39e54b726faf_28 e = branch check_39e54b726faf_28 ↔ matched check_39e54b726faf_28 e :=
  branch_iff check_39e54b726faf_28 e
example : tests check_39e54b726faf_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十七条（节选）　对传统医药、传统工艺美术等非物质文化遗产项目的保护、保存，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_362e5db5185c_47 : Rule :=
  ⟨"对传统医药、传统工艺美术等非物质文化遗产项目的保护、保存，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_362e5db5185c_47 (e : Evidence) :
    review check_362e5db5185c_47 e = branch check_362e5db5185c_47 ↔ matched check_362e5db5185c_47 e :=
  branch_iff check_362e5db5185c_47 e
example : tests check_362e5db5185c_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三十条（节选）　国家另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_320154dd1bad_30 : Rule :=
  ⟨"", "国家另有规定", "的，依照其规定执行", .state, [], true⟩
theorem rule_320154dd1bad_30 (e : Evidence) :
    review check_320154dd1bad_30 e = branch check_320154dd1bad_30 ↔ matched check_320154dd1bad_30 e :=
  branch_iff check_320154dd1bad_30 e
example : tests check_320154dd1bad_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
