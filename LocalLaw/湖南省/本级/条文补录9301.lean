import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第八条（节选）　县级以上人民政府应当对下列种质资源予以重点保护：（一）列入国家和省重点保护天然种质资源目录的；（二）珍稀、濒危的；（三）地方特色农作物、优良乡土树种等本省特有、需要重点保护的；（四）其他具有特殊价值需要重点保护的。
按项核对办理要求
-/
def check_9e61bd5e16bb_8 : Rule :=
  ⟨"县级以上人民政府应当对下列种质资源予以重点保护：", .duty, ["列入国家和省重点保护天然种质资源目录的", "珍稀、濒危的", "地方特色农作物、优良乡土树种等本省特有、需要重点保护的", "其他具有特殊价值需要重点保护的"]⟩
theorem rule_9e61bd5e16bb_8 (i : Nat) (e : Evidence) :
    review check_9e61bd5e16bb_8 i e = positive check_9e61bd5e16bb_8.mode ↔
    e.scope check_9e61bd5e16bb_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e61bd5e16bb_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e61bd5e16bb_8 i e
example : tests check_9e61bd5e16bb_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第五条（节选）　下列重大事项应当提请省人大常委会审议，由省人大常委会作出相应的决议或者决定：（一）省人民政府提出的国民经济和社会发展五年规划调整方案、国民经济和社会发展计划调整方案；（二）省人民政府提出的本级预算的调整方案；（三）省人民政府提出的本级决算草案；（四）撤销设区的市、自治州人民代表大会及其常务委员会的不适当的决议、决定；（五）撤销省人民政府不适当的决定和命令；（六）省人民代表大会授权省人大常委会决定的重大事项；（七）法律、法规规定应当由省人大常委会决定的其他重大事项。
按项核对办理要求
-/
def check_89b11d5aa2ba_5 : Rule :=
  ⟨"下列重大事项应当提请省人大常委会审议，由省人大常委会作出相应的决议或者决定：", .duty, ["省人民政府提出的国民经济和社会发展五年规划调整方案、国民经济和社会发展计划调整方案", "省人民政府提出的本级预算的调整方案", "省人民政府提出的本级决算草案", "撤销设区的市、自治州人民代表大会及其常务委员会的不适当的决议、决定", "撤销省人民政府不适当的决定和命令", "省人民代表大会授权省人大常委会决定的重大事项", "法律、法规规定应当由省人大常委会决定的其他重大事项"]⟩
theorem rule_89b11d5aa2ba_5 (i : Nat) (e : Evidence) :
    review check_89b11d5aa2ba_5 i e = positive check_89b11d5aa2ba_5.mode ↔
    e.scope check_89b11d5aa2ba_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89b11d5aa2ba_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89b11d5aa2ba_5 i e
example : tests check_89b11d5aa2ba_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）预算执行情况的报告、决算草案报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于国有资产管理情况的报告；（四）省人民政府关于政府债务管理情况的报告；（五）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（六）省人民政府关于金融工作有关情况的报告；（七）常务委员会执法检查组提出的执法检查报告；（八）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（九）常务委员会办公厅和有关部门关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（十）常务委员会法制工作委员会关于备案审查工作情况的报告；（十一）其他报告。
按项核对审议与决定事项
-/
def check_6c4c3da238b9_20 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "预算执行情况的报告、决算草案报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于政府债务管理情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于金融工作有关情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会办公厅和有关部门关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_6c4c3da238b9_20 (i : Nat) (e : Evidence) :
    review check_6c4c3da238b9_20 i e = positive check_6c4c3da238b9_20.mode ↔
    e.scope check_6c4c3da238b9_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c4c3da238b9_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c4c3da238b9_20 i e
example : tests check_6c4c3da238b9_20 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出大会主席团和秘书长名单草案以及大会需要设立的委员会组成人员名单草案；（三）确认新选出的省人民代表大会代表的代表资格；（四）决定列席会议人员名单；（五）会议有关报告材料和其他事项。
按项核对列明工作
-/
def check_af71b7de1f3a_5 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出大会主席团和秘书长名单草案以及大会需要设立的委员会组成人员名单草案", "确认新选出的省人民代表大会代表的代表资格", "决定列席会议人员名单", "会议有关报告材料和其他事项"]⟩
theorem rule_af71b7de1f3a_5 (i : Nat) (e : Evidence) :
    review check_af71b7de1f3a_5 i e = positive check_af71b7de1f3a_5.mode ↔
    e.scope check_af71b7de1f3a_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af71b7de1f3a_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_af71b7de1f3a_5 i e
example : tests check_af71b7de1f3a_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第七条（节选）　本条例第六条规定的募捐人应当每年在国务院民政部门指定的信息平台公布下列信息，内容变更时应当及时更新：（一）名称、地址；（二）法定代表人、理事会、监事会和办事机构的基本情况；（三）章程和业务范围；（四）募捐财产的管理和使用情况；（五）年度工作报告、财务会计报告和审计报告；（六）法律、法规规定应当公开的其他信息。
按项核对办理要求
-/
def check_34028403cd11_7 : Rule :=
  ⟨"本条例第六条规定的募捐人应当每年在国务院民政部门指定的信息平台公布下列信息，内容变更时应当及时更新：", .duty, ["名称、地址", "法定代表人、理事会、监事会和办事机构的基本情况", "章程和业务范围", "募捐财产的管理和使用情况", "年度工作报告、财务会计报告和审计报告", "法律、法规规定应当公开的其他信息"]⟩
theorem rule_34028403cd11_7 (i : Nat) (e : Evidence) :
    review check_34028403cd11_7 i e = positive check_34028403cd11_7.mode ↔
    e.scope check_34028403cd11_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34028403cd11_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34028403cd11_7 i e
example : tests check_34028403cd11_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第八条（节选）　募捐人可以通过下列方式开展募捐：（一）通过广播、电视、报刊、网站等媒体劝募；（二）在公共场所摆放募捐箱；（三）两名以上的工作人员持募捐人有效证件劝募；（四）寄发劝募函或者发送劝募信息；（五）义演、义赛、义卖、义拍；（六）其他适当方式。
按项核对可选方式
-/
def check_34028403cd11_8 : Rule :=
  ⟨"募捐人可以通过下列方式开展募捐：", .option, ["通过广播、电视、报刊、网站等媒体劝募", "在公共场所摆放募捐箱", "两名以上的工作人员持募捐人有效证件劝募", "寄发劝募函或者发送劝募信息", "义演、义赛、义卖、义拍", "其他适当方式"]⟩
theorem rule_34028403cd11_8 (i : Nat) (e : Evidence) :
    review check_34028403cd11_8 i e = positive check_34028403cd11_8.mode ↔
    e.scope check_34028403cd11_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34028403cd11_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34028403cd11_8 i e
example : tests check_34028403cd11_8 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十七条（节选）　南岳区人民政府应当按照下列规定做好风景名胜区内的整治和拆迁工作：（一）对违法建（构）筑物，责令限期拆除并恢复植被和地貌；（二）对虽经批准，但严重影响景观、污染环境、妨碍游览的建（构）筑物，限期进行整治或者拆除，并依法予以补偿；（三）对居住在核心景区道路两侧边沟外缘起三十米范围内和景观单元内的村（居）民，应当逐步外迁，并依法予以安置和补偿。
按项核对办理要求
-/
def check_2190882a59d1_17 : Rule :=
  ⟨"南岳区人民政府应当按照下列规定做好风景名胜区内的整治和拆迁工作：", .duty, ["对违法建（构）筑物，责令限期拆除并恢复植被和地貌", "对虽经批准，但严重影响景观、污染环境、妨碍游览的建（构）筑物，限期进行整治或者拆除，并依法予以补偿", "对居住在核心景区道路两侧边沟外缘起三十米范围内和景观单元内的村（居）民，应当逐步外迁，并依法予以安置和补偿"]⟩
theorem rule_2190882a59d1_17 (i : Nat) (e : Evidence) :
    review check_2190882a59d1_17 i e = positive check_2190882a59d1_17.mode ↔
    e.scope check_2190882a59d1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2190882a59d1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2190882a59d1_17 i e
example : tests check_2190882a59d1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十二条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市（自治州）人民政府制定的规章；（二）县级以上人民政府及其办公室（厅）制定的规范性文件；（三）省人民政府及其所属部门，设区的市（自治州）和自治县人民政府及其所属部门，根据地方性法规、自治条例和单行条例的授权就地方性法规、自治条例和单行条例适用中的具体问题所作的规定；（四）县级以上监察委员会制定的规范性文件；（五）县级以上人民法院、人民检察院制定的规范性文件；（六）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_937e2cef25da_42 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市（自治州）人民政府制定的规章", "县级以上人民政府及其办公室（厅）制定的规范性文件", "省人民政府及其所属部门，设区的市（自治州）和自治县人民政府及其所属部门，根据地方性法规、自治条例和单行条例的授权就地方性法规、自治条例和单行条例适用中的具体问题所作的规定", "县级以上监察委员会制定的规范性文件", "县级以上人民法院、人民检察院制定的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_937e2cef25da_42 (i : Nat) (e : Evidence) :
    review check_937e2cef25da_42 i e = positive check_937e2cef25da_42.mode ↔
    e.scope check_937e2cef25da_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_937e2cef25da_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_937e2cef25da_42 i e
example : tests check_937e2cef25da_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十三条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市（自治州）和县（市、区）人民代表大会及其常务委员会作出的决议、决定；（二）设区的市（自治州）人民政府制定的规章；（三）乡镇人民代表大会作出的决议、决定；（四）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_937e2cef25da_43 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市（自治州）和县（市、区）人民代表大会及其常务委员会作出的决议、决定", "设区的市（自治州）人民政府制定的规章", "乡镇人民代表大会作出的决议、决定", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_937e2cef25da_43 (i : Nat) (e : Evidence) :
    review check_937e2cef25da_43 i e = positive check_937e2cef25da_43.mode ↔
    e.scope check_937e2cef25da_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_937e2cef25da_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_937e2cef25da_43 i e
example : tests check_937e2cef25da_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六条（节选）　下列事项应当由省人民代表大会制定地方性法规：（一）本省行政区域内的特别重大事项；（二）法律授权省级人民代表大会制定地方性法规的事项；（三）省人民代表大会或其常务委员会认为应当由省人民代表大会制定地方性法规的其他事项。
按项核对地方立法事项
-/
def check_fc8a9b27dd84_6 : Rule :=
  ⟨"下列事项应当由省人民代表大会制定地方性法规：", .legislation, ["本省行政区域内的特别重大事项", "法律授权省级人民代表大会制定地方性法规的事项", "省人民代表大会或其常务委员会认为应当由省人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_fc8a9b27dd84_6 (i : Nat) (e : Evidence) :
    review check_fc8a9b27dd84_6 i e = positive check_fc8a9b27dd84_6.mode ↔
    e.scope check_fc8a9b27dd84_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc8a9b27dd84_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fc8a9b27dd84_6 i e
example : tests check_fc8a9b27dd84_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第九条（节选）　地方金融组织的下列事项，应当经省人民政府地方金融监督管理部门审批：（一）合并、分立；（二）减少注册资本；（三）变更业务范围和经营区域；（四）变更控股股东、实际控制人。
按项核对办理要求
-/
def check_3267d4dc36fb_9 : Rule :=
  ⟨"地方金融组织的下列事项，应当经省人民政府地方金融监督管理部门审批：", .duty, ["合并、分立", "减少注册资本", "变更业务范围和经营区域", "变更控股股东、实际控制人"]⟩
theorem rule_3267d4dc36fb_9 (i : Nat) (e : Evidence) :
    review check_3267d4dc36fb_9 i e = positive check_3267d4dc36fb_9.mode ↔
    e.scope check_3267d4dc36fb_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3267d4dc36fb_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3267d4dc36fb_9 i e
example : tests check_3267d4dc36fb_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十条（节选）　地方金融组织的下列事项，应当自分支机构设立之日起或者相关事项变更之日起三十日内向省人民政府地方金融监督管理部门备案：（一）设立分支机构；（二）变更名称、住所或者主要经营场所；（三）增加注册资本；（四）变更董事、监事、高级管理人员；（五）除变更控股股东、实际控制人以外的其他股权变动事项；（六）省人民政府地方金融监督管理部门规定的其他备案事项。
按项核对办理要求
-/
def check_3267d4dc36fb_10 : Rule :=
  ⟨"地方金融组织的下列事项，应当自分支机构设立之日起或者相关事项变更之日起三十日内向省人民政府地方金融监督管理部门备案：", .duty, ["设立分支机构", "变更名称、住所或者主要经营场所", "增加注册资本", "变更董事、监事、高级管理人员", "除变更控股股东、实际控制人以外的其他股权变动事项", "省人民政府地方金融监督管理部门规定的其他备案事项"]⟩
theorem rule_3267d4dc36fb_10 (i : Nat) (e : Evidence) :
    review check_3267d4dc36fb_10 i e = positive check_3267d4dc36fb_10.mode ↔
    e.scope check_3267d4dc36fb_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3267d4dc36fb_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3267d4dc36fb_10 i e
example : tests check_3267d4dc36fb_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十三条（节选）　城市规划区内裸露地面应当按照下列规定进行扬尘污染防治：（一）市政道路以及河道沿线、公共用地的裸露地面，由相关主管部门组织实施绿化、透水铺装或者覆盖；（二）暂时不能开工的建设用地，由土地使用权人、建设单位对裸露地面采取设置防尘网或者防尘布等措施进行覆盖，不能开工超过三个月的，应当进行绿化、透水铺装；（三）其他裸露地面由土地使用权人、管理单位进行绿化、透水铺装或者覆盖。
按项核对办理要求
-/
def check_f247cf0f2efd_23 : Rule :=
  ⟨"城市规划区内裸露地面应当按照下列规定进行扬尘污染防治：", .duty, ["市政道路以及河道沿线、公共用地的裸露地面，由相关主管部门组织实施绿化、透水铺装或者覆盖", "暂时不能开工的建设用地，由土地使用权人、建设单位对裸露地面采取设置防尘网或者防尘布等措施进行覆盖，不能开工超过三个月的，应当进行绿化、透水铺装", "其他裸露地面由土地使用权人、管理单位进行绿化、透水铺装或者覆盖"]⟩
theorem rule_f247cf0f2efd_23 (i : Nat) (e : Evidence) :
    review check_f247cf0f2efd_23 i e = positive check_f247cf0f2efd_23.mode ↔
    e.scope check_f247cf0f2efd_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f247cf0f2efd_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f247cf0f2efd_23 i e
example : tests check_f247cf0f2efd_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十七条（节选）　居民会议行使下列职权：（一）听取居民委员会的工作报告和财务收支情况报告，监督居民委员会的工作。（二）撤销和补选居民委员会成员。（三）制定和修改居民公约。（四）讨论决定本居住地区涉及全体居民利益的其他重要问题。
按项核对明列职责
-/
def check_6751b24836d2_17 : Rule :=
  ⟨"居民会议行使下列职权：", .role, ["听取居民委员会的工作报告和财务收支情况报告，监督居民委员会的工作", "撤销和补选居民委员会成员", "制定和修改居民公约", "讨论决定本居住地区涉及全体居民利益的其他重要问题"]⟩
theorem rule_6751b24836d2_17 (i : Nat) (e : Evidence) :
    review check_6751b24836d2_17 i e = positive check_6751b24836d2_17.mode ↔
    e.scope check_6751b24836d2_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6751b24836d2_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6751b24836d2_17 i e
example : tests check_6751b24836d2_17 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二十四条（节选）　有防洪任务的县级以上人民政府可以通过下列途径筹措防洪资金：（一）财政安排资金；（二）依照国务院规定设立水利建设基金；（三）社会捐赠；（四）其他依法用于防洪的资金。
按项核对可选方式
-/
def check_ec2268f15ef2_24 : Rule :=
  ⟨"有防洪任务的县级以上人民政府可以通过下列途径筹措防洪资金：", .option, ["财政安排资金", "依照国务院规定设立水利建设基金", "社会捐赠", "其他依法用于防洪的资金"]⟩
theorem rule_ec2268f15ef2_24 (i : Nat) (e : Evidence) :
    review check_ec2268f15ef2_24 i e = positive check_ec2268f15ef2_24.mode ↔
    e.scope check_ec2268f15ef2_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec2268f15ef2_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec2268f15ef2_24 i e
example : tests check_ec2268f15ef2_24 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十一条（节选）　单位和个人在崀山风景名胜区内申请建设项目，应当经崀山风景名胜区管理机构审核后，按下列规定进行选址方案核准：（一）建设索道、缆车等大型建设工程，由省人民政府林业主管部门核准；（二）其他建设项目由市人民政府林业主管部门审查后报省人民政府林业主管部门核准。
按项核对办理要求
-/
def check_a7a7aa1d3ac1_21 : Rule :=
  ⟨"单位和个人在崀山风景名胜区内申请建设项目，应当经崀山风景名胜区管理机构审核后，按下列规定进行选址方案核准：", .duty, ["建设索道、缆车等大型建设工程，由省人民政府林业主管部门核准", "其他建设项目由市人民政府林业主管部门审查后报省人民政府林业主管部门核准"]⟩
theorem rule_a7a7aa1d3ac1_21 (i : Nat) (e : Evidence) :
    review check_a7a7aa1d3ac1_21 i e = positive check_a7a7aa1d3ac1_21.mode ↔
    e.scope check_a7a7aa1d3ac1_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7a7aa1d3ac1_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7a7aa1d3ac1_21 i e
example : tests check_a7a7aa1d3ac1_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十四条（节选）　监理单位实施监理应当按照下列程序进行：（一）组建监理机构，确定监理人员，编制监理规划并将监理规划提交项目法人；（二）按照工程建设进度分专业编制监理细则；（三）按照监理细则进行监理；（四）参与工程竣工验收，签署监理意见；（五）监理业务完成后，向项目法人移交监理档案资料。
按项核对办理要求
-/
def check_abcd02e455d4_24 : Rule :=
  ⟨"监理单位实施监理应当按照下列程序进行：", .duty, ["组建监理机构，确定监理人员，编制监理规划并将监理规划提交项目法人", "按照工程建设进度分专业编制监理细则", "按照监理细则进行监理", "参与工程竣工验收，签署监理意见", "监理业务完成后，向项目法人移交监理档案资料"]⟩
theorem rule_abcd02e455d4_24 (i : Nat) (e : Evidence) :
    review check_abcd02e455d4_24 i e = positive check_abcd02e455d4_24.mode ↔
    e.scope check_abcd02e455d4_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abcd02e455d4_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_abcd02e455d4_24 i e
example : tests check_abcd02e455d4_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第十一条（节选）　教育督导按照下列程序进行：（一）根据教育督导规划制定具体工作方案；（二）书面通知被督导单位；（三）被督导单位根据督导内容进行自查自评，提交自查自评报告和相关材料；（四）对被督导单位进行检查或者评估；（五）向被督导单位通报督导情况，作出督导结论，提出奖惩、整改意见；（六）向本级人民政府和上一级教育督导机构提交督导报告。
按项核对办理规定
-/
def check_af5d1b19f8e4_11 : Rule :=
  ⟨"教育督导按照下列程序进行：", .standard, ["根据教育督导规划制定具体工作方案", "书面通知被督导单位", "被督导单位根据督导内容进行自查自评，提交自查自评报告和相关材料", "对被督导单位进行检查或者评估", "向被督导单位通报督导情况，作出督导结论，提出奖惩、整改意见", "向本级人民政府和上一级教育督导机构提交督导报告"]⟩
theorem rule_af5d1b19f8e4_11 (i : Nat) (e : Evidence) :
    review check_af5d1b19f8e4_11 i e = positive check_af5d1b19f8e4_11.mode ↔
    e.scope check_af5d1b19f8e4_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af5d1b19f8e4_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_af5d1b19f8e4_11 i e
example : tests check_af5d1b19f8e4_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十一条（节选）　有下列条件之一的单位和个人，由各级人民政府给予奖励：（一）发展渔业生产和保护渔业资源成绩显著的。（二）在渔业科学研究和技术推广工作中有突出贡献的。（三）贯彻执行渔业法律、法规有突出成绩的。
按项核对择一事由
-/
def check_120c656d809b_31 : Rule :=
  ⟨"有下列条件之一的单位和个人，由各级人民政府给予奖励：", .trigger, ["发展渔业生产和保护渔业资源成绩显著的", "在渔业科学研究和技术推广工作中有突出贡献的", "贯彻执行渔业法律、法规有突出成绩的"]⟩
theorem rule_120c656d809b_31 (i : Nat) (e : Evidence) :
    review check_120c656d809b_31 i e = positive check_120c656d809b_31.mode ↔
    e.scope check_120c656d809b_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_120c656d809b_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_120c656d809b_31 i e
example : tests check_120c656d809b_31 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第十五条（节选）　业主大会决定下列事项：（一）制定、修改业主大会议事规则；（二）制定、修改管理规约；（三）选举业主委员会或者更换业主委员会委员；（四）改变和撤销业主委员会不适当的决定；（五）决定业主大会、业主委员会工作经费、业主委员会委员工作津贴及标准；（六）确定物业服务内容、标准及物业服务收费方案；（七）决定选聘、续聘和解聘物业服务企业；（八）筹集和使用专项维修资金；（九）改建、重建建筑物及其附属设施；（十）利用共用部位、共用设施设备进行经营的方式以及所得收益的分配与使用；（十一）有关共有和共同管理权利的其他重大事项。
按项核对审议与决定事项
-/
def check_f6cb45b649f8_15 : Rule :=
  ⟨"业主大会决定下列事项：", .agenda, ["制定、修改业主大会议事规则", "制定、修改管理规约", "选举业主委员会或者更换业主委员会委员", "改变和撤销业主委员会不适当的决定", "决定业主大会、业主委员会工作经费、业主委员会委员工作津贴及标准", "确定物业服务内容、标准及物业服务收费方案", "决定选聘、续聘和解聘物业服务企业", "筹集和使用专项维修资金", "改建、重建建筑物及其附属设施", "利用共用部位、共用设施设备进行经营的方式以及所得收益的分配与使用", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_f6cb45b649f8_15 (i : Nat) (e : Evidence) :
    review check_f6cb45b649f8_15 i e = positive check_f6cb45b649f8_15.mode ↔
    e.scope check_f6cb45b649f8_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6cb45b649f8_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f6cb45b649f8_15 i e
example : tests check_f6cb45b649f8_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十四条（节选）　在风景名胜区内从事下列活动，应当经风景名胜区管理机构审核后,依法报有关主管部门审批:（一）设置、张贴广告；（二）疏浚河道、拦河筑坝、修建码头等改变水资源、水环境自然状态的活动；（三）摆摊设点、照相摄影、游艺娱乐、餐饮服务等经营活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_702541819ee8_14 : Rule :=
  ⟨"在风景名胜区内从事下列活动，应当经风景名胜区管理机构审核后,依法报有关主管部门审批:", .duty, ["设置、张贴广告", "疏浚河道、拦河筑坝、修建码头等改变水资源、水环境自然状态的活动", "摆摊设点、照相摄影、游艺娱乐、餐饮服务等经营活动", "其他影响生态和景观的活动"]⟩
theorem rule_702541819ee8_14 (i : Nat) (e : Evidence) :
    review check_702541819ee8_14 i e = positive check_702541819ee8_14.mode ↔
    e.scope check_702541819ee8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_702541819ee8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_702541819ee8_14 i e
example : tests check_702541819ee8_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十一条（节选）　保护管理责任人按照下列规定确定：（一）红色资源保护管理机构法定代表人或者主要负责人为责任人；（二）无保护管理机构的，管理使用单位主要负责人为责任人；（三）集体所有的，所属集体组织主要负责人为责任人；（四）私人所有的，所有人及其管理使用人为责任人；（五）权属不明确的，由红色资源管理部门指定责任人。
按项核对办理规定
-/
def check_01b09441d620_21 : Rule :=
  ⟨"保护管理责任人按照下列规定确定：", .standard, ["红色资源保护管理机构法定代表人或者主要负责人为责任人", "无保护管理机构的，管理使用单位主要负责人为责任人", "集体所有的，所属集体组织主要负责人为责任人", "私人所有的，所有人及其管理使用人为责任人", "权属不明确的，由红色资源管理部门指定责任人"]⟩
theorem rule_01b09441d620_21 (i : Nat) (e : Evidence) :
    review check_01b09441d620_21 i e = positive check_01b09441d620_21.mode ↔
    e.scope check_01b09441d620_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01b09441d620_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01b09441d620_21 i e
example : tests check_01b09441d620_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十四条（节选）　鼓励采用下列绿色建筑技术：（一）智能建造技术；（二）超低能耗等节能建筑技术；（三）装配式建筑以及绿色装饰装修技术；（四）立体绿化技术；（五）建筑信息模型应用技术；（六）可再生能源和清洁能源应用技术；（七）建筑遮阳和高性能门窗技术；（八）高强钢筋和高性能混凝土、再生骨料混凝土技术；（九）建筑垃圾再生利用技术；（十）雨水和再生水利用技术；（十一）其他绿色建筑新技术。
按项核对政策支持
-/
def check_373c4c22b665_34 : Rule :=
  ⟨"鼓励采用下列绿色建筑技术：", .support, ["智能建造技术", "超低能耗等节能建筑技术", "装配式建筑以及绿色装饰装修技术", "立体绿化技术", "建筑信息模型应用技术", "可再生能源和清洁能源应用技术", "建筑遮阳和高性能门窗技术", "高强钢筋和高性能混凝土、再生骨料混凝土技术", "建筑垃圾再生利用技术", "雨水和再生水利用技术", "其他绿色建筑新技术"]⟩
theorem rule_373c4c22b665_34 (i : Nat) (e : Evidence) :
    review check_373c4c22b665_34 i e = positive check_373c4c22b665_34.mode ↔
    e.scope check_373c4c22b665_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_373c4c22b665_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_373c4c22b665_34 i e
example : tests check_373c4c22b665_34 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十一条（节选）　行政执法必须以法律、法规、规章为依据，并遵守下列规定：（一）符合法定权限；（二）依照法定程序；（三）证据确凿，事实清楚；（四）正确适用法律、法规、规章；（五）处理公正、适当。
按项核对办理要求
-/
def check_012111d661a3_11 : Rule :=
  ⟨"行政执法必须以法律、法规、规章为依据，并遵守下列规定：", .duty, ["符合法定权限", "依照法定程序", "证据确凿，事实清楚", "正确适用法律、法规、规章", "处理公正、适当"]⟩
theorem rule_012111d661a3_11 (i : Nat) (e : Evidence) :
    review check_012111d661a3_11 i e = positive check_012111d661a3_11.mode ↔
    e.scope check_012111d661a3_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_012111d661a3_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_012111d661a3_11 i e
example : tests check_012111d661a3_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第七条（节选）　县级以上人民政府财政部门应当加强对本级各部门预算草案的审核，重点对下列事项进行监督：（一）是否真实、完整提供预算编制基础数据；（二）是否将税收、非税收入、财政转移支付、政府债务等财政收入和支出全部列入预算；（三）是否超出规定的范围或者标准编列支出预算；（四）是否按照规定设置绩效目标、运用绩效评价结果。
按项核对办理要求
-/
def check_08176057a61a_7 : Rule :=
  ⟨"县级以上人民政府财政部门应当加强对本级各部门预算草案的审核，重点对下列事项进行监督：", .duty, ["是否真实、完整提供预算编制基础数据", "是否将税收、非税收入、财政转移支付、政府债务等财政收入和支出全部列入预算", "是否超出规定的范围或者标准编列支出预算", "是否按照规定设置绩效目标、运用绩效评价结果"]⟩
theorem rule_08176057a61a_7 (i : Nat) (e : Evidence) :
    review check_08176057a61a_7 i e = positive check_08176057a61a_7.mode ↔
    e.scope check_08176057a61a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_08176057a61a_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_08176057a61a_7 i e
example : tests check_08176057a61a_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、节庆等活动；（三）以围、填、堵、截等方式改变水资源、水环境自然状态；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_5c502569772d_20 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐、节庆等活动", "以围、填、堵、截等方式改变水资源、水环境自然状态", "其他影响生态和景观的活动"]⟩
theorem rule_5c502569772d_20 (i : Nat) (e : Evidence) :
    review check_5c502569772d_20 i e = positive check_5c502569772d_20.mode ↔
    e.scope check_5c502569772d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c502569772d_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c502569772d_20 i e
example : tests check_5c502569772d_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第十三条（节选）　禁止小作坊生产加工下列食品：（一）乳制品；（二）声称具有保健功能的食品；（三）专供婴幼儿、孕产妇和其他特定人群的主辅食品；（四）采用传统酿制工艺以外的其他方法生产的酒类、酱油和食醋；（五）食品添加剂；（六）国家和省禁止生产加工的其他食品。
按项核对明列禁止
-/
def check_8f5076f2d086_13 : Rule :=
  ⟨"禁止小作坊生产加工下列食品：", .ban, ["乳制品", "声称具有保健功能的食品", "专供婴幼儿、孕产妇和其他特定人群的主辅食品", "采用传统酿制工艺以外的其他方法生产的酒类、酱油和食醋", "食品添加剂", "国家和省禁止生产加工的其他食品"]⟩
theorem rule_8f5076f2d086_13 (i : Nat) (e : Evidence) :
    review check_8f5076f2d086_13 i e = positive check_8f5076f2d086_13.mode ↔
    e.scope check_8f5076f2d086_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f5076f2d086_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f5076f2d086_13 i e
example : tests check_8f5076f2d086_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二十六条（节选）　禁止食品摊贩经营下列食品：（一）自制裱花蛋糕、生食水（海）产品、现制乳制品、散装白酒；（二）专供婴幼儿和其他特定人群的主辅食品；（三）国家和省禁止经营的其他食品。
按项核对明列禁止
-/
def check_8f5076f2d086_26 : Rule :=
  ⟨"禁止食品摊贩经营下列食品：", .ban, ["自制裱花蛋糕、生食水（海）产品、现制乳制品、散装白酒", "专供婴幼儿和其他特定人群的主辅食品", "国家和省禁止经营的其他食品"]⟩
theorem rule_8f5076f2d086_26 (i : Nat) (e : Evidence) :
    review check_8f5076f2d086_26 i e = positive check_8f5076f2d086_26.mode ↔
    e.scope check_8f5076f2d086_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f5076f2d086_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f5076f2d086_26 i e
example : tests check_8f5076f2d086_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
