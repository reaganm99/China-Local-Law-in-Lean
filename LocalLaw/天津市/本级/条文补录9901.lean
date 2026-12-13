import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第四十条（节选）　管委会在市人民政府和滨海新区人民政府确定由其管理的其他区域的管理活动，可以参照本条例执行。
可选行为记录
-/
def check_3a3560ea55e1_40 : Rule :=
  ⟨"管委会在市人民政府和滨海新区人民政府确定由其管理的其他区域的管理活动，", "参照本条例执行", .ordinary⟩
theorem rule_3a3560ea55e1_40 (e : Evidence) :
    (review check_3a3560ea55e1_40 e = success check_3a3560ea55e1_40.mode ↔
      e.scope check_3a3560ea55e1_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3a3560ea55e1_40 e = .yes ∧ e.actionRecord check_3a3560ea55e1_40.action = .yes) ∧
    (review check_3a3560ea55e1_40 e = .unused ↔
      e.scope check_3a3560ea55e1_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3a3560ea55e1_40 e, unused_iff check_3a3560ea55e1_40 e⟩
example : tests check_3a3560ea55e1_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十条（节选）　有本条例第二十九条第一项情形，当事人未申请办理注销登记的，不动产登记机构可以根据有关部门提供的不动产灭失证明文件，将注销事项记载于不动产登记簿，原不动产权属证书作废。
可选行为记录
-/
def check_33d26e8efb13_30 : Rule :=
  ⟨"有本条例第二十九条第一项情形，当事人未申请办理注销登记的，不动产登记机构", "根据有关部门提供的不动产灭失证明文件，将注销事项记载于不动产登记簿，原不动产权属证书作废", .ordinary⟩
theorem rule_33d26e8efb13_30 (e : Evidence) :
    (review check_33d26e8efb13_30 e = success check_33d26e8efb13_30.mode ↔
      e.scope check_33d26e8efb13_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_33d26e8efb13_30 e = .yes ∧ e.actionRecord check_33d26e8efb13_30.action = .yes) ∧
    (review check_33d26e8efb13_30 e = .unused ↔
      e.scope check_33d26e8efb13_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_33d26e8efb13_30 e, unused_iff check_33d26e8efb13_30 e⟩
example : tests check_33d26e8efb13_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十三条（节选）　代表建议、批评和意见以及承办单位的答复和落实情况等相关信息，可以通过市人民代表大会常务委员会网站向社会公开。
可选行为记录
-/
def check_6d1388a5ca37_33 : Rule :=
  ⟨"代表建议、批评和意见以及承办单位的答复和落实情况等相关信息，", "通过市人民代表大会常务委员会网站向社会公开", .ordinary⟩
theorem rule_6d1388a5ca37_33 (e : Evidence) :
    (review check_6d1388a5ca37_33 e = success check_6d1388a5ca37_33.mode ↔
      e.scope check_6d1388a5ca37_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6d1388a5ca37_33 e = .yes ∧ e.actionRecord check_6d1388a5ca37_33.action = .yes) ∧
    (review check_6d1388a5ca37_33 e = .unused ↔
      e.scope check_6d1388a5ca37_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6d1388a5ca37_33 e, unused_iff check_6d1388a5ca37_33 e⟩
example : tests check_6d1388a5ca37_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十条（节选）　代表议案一般在代表大会会议期间提出，也可以在代表大会闭会期间提出。
可选行为记录
-/
def check_8b7fb74b7800_10 : Rule :=
  ⟨"代表议案一般在代表大会会议期间提出，也", "在代表大会闭会期间提出", .ordinary⟩
theorem rule_8b7fb74b7800_10 (e : Evidence) :
    (review check_8b7fb74b7800_10 e = success check_8b7fb74b7800_10.mode ↔
      e.scope check_8b7fb74b7800_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8b7fb74b7800_10 e = .yes ∧ e.actionRecord check_8b7fb74b7800_10.action = .yes) ∧
    (review check_8b7fb74b7800_10 e = .unused ↔
      e.scope check_8b7fb74b7800_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8b7fb74b7800_10 e, unused_iff check_8b7fb74b7800_10 e⟩
example : tests check_8b7fb74b7800_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十六条（节选）　市人大常委会根据市人民检察院检察长的建议，可以撤换区人民检察院检察长、副检察长、检察委员会委员。
可选行为记录
-/
def check_989fe93b7488_16 : Rule :=
  ⟨"市人大常委会根据市人民检察院检察长的建议，", "撤换区人民检察院检察长、副检察长、检察委员会委员", .ordinary⟩
theorem rule_989fe93b7488_16 (e : Evidence) :
    (review check_989fe93b7488_16 e = success check_989fe93b7488_16.mode ↔
      e.scope check_989fe93b7488_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_989fe93b7488_16 e = .yes ∧ e.actionRecord check_989fe93b7488_16.action = .yes) ∧
    (review check_989fe93b7488_16 e = .unused ↔
      e.scope check_989fe93b7488_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_989fe93b7488_16 e, unused_iff check_989fe93b7488_16 e⟩
example : tests check_989fe93b7488_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第六条（节选）　在公示法规草案时，根据需要可以公示说明、修改情况等有关立法背景材料。
可选行为记录
-/
def check_732543c7aafd_6 : Rule :=
  ⟨"在公示法规草案时，根据需要", "公示说明、修改情况等有关立法背景材料", .ordinary⟩
theorem rule_732543c7aafd_6 (e : Evidence) :
    (review check_732543c7aafd_6 e = success check_732543c7aafd_6.mode ↔
      e.scope check_732543c7aafd_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_732543c7aafd_6 e = .yes ∧ e.actionRecord check_732543c7aafd_6.action = .yes) ∧
    (review check_732543c7aafd_6 e = .unused ↔
      e.scope check_732543c7aafd_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_732543c7aafd_6 e, unused_iff check_732543c7aafd_6 e⟩
example : tests check_732543c7aafd_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第五条（节选）　市人大常委会检查法律实施情况，可以同时对相关法规或者相关法律制度实施情况进行检查。
可选行为记录
-/
def check_9b878f7b56ad_5 : Rule :=
  ⟨"市人大常委会检查法律实施情况，", "同时对相关法规或者相关法律制度实施情况进行检查", .ordinary⟩
theorem rule_9b878f7b56ad_5 (e : Evidence) :
    (review check_9b878f7b56ad_5 e = success check_9b878f7b56ad_5.mode ↔
      e.scope check_9b878f7b56ad_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b878f7b56ad_5 e = .yes ∧ e.actionRecord check_9b878f7b56ad_5.action = .yes) ∧
    (review check_9b878f7b56ad_5 e = .unused ↔
      e.scope check_9b878f7b56ad_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b878f7b56ad_5 e, unused_iff check_9b878f7b56ad_5 e⟩
example : tests check_9b878f7b56ad_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十八条（节选）　市人大常委会会议审议执法检查报告，可以同时听取和审议市人民政府、市监察委员会、市高级人民法院或者市人民检察院相关专项工作报告。
可选行为记录
-/
def check_9b878f7b56ad_28 : Rule :=
  ⟨"市人大常委会会议审议执法检查报告，", "同时听取和审议市人民政府、市监察委员会、市高级人民法院或者市人民检察院相关专项工作报告", .ordinary⟩
theorem rule_9b878f7b56ad_28 (e : Evidence) :
    (review check_9b878f7b56ad_28 e = success check_9b878f7b56ad_28.mode ↔
      e.scope check_9b878f7b56ad_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b878f7b56ad_28 e = .yes ∧ e.actionRecord check_9b878f7b56ad_28.action = .yes) ∧
    (review check_9b878f7b56ad_28 e = .unused ↔
      e.scope check_9b878f7b56ad_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b878f7b56ad_28 e, unused_iff check_9b878f7b56ad_28 e⟩
example : tests check_9b878f7b56ad_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第二十条（节选）　本市各区人大常委会根据自身实际情况，可以参照本规定制定具体办法。
可选行为记录
-/
def check_d4c2df3fc5cd_20 : Rule :=
  ⟨"本市各区人大常委会根据自身实际情况，", "参照本规定制定具体办法", .ordinary⟩
theorem rule_d4c2df3fc5cd_20 (e : Evidence) :
    (review check_d4c2df3fc5cd_20 e = success check_d4c2df3fc5cd_20.mode ↔
      e.scope check_d4c2df3fc5cd_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d4c2df3fc5cd_20 e = .yes ∧ e.actionRecord check_d4c2df3fc5cd_20.action = .yes) ∧
    (review check_d4c2df3fc5cd_20 e = .unused ↔
      e.scope check_d4c2df3fc5cd_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d4c2df3fc5cd_20 e, unused_iff check_d4c2df3fc5cd_20 e⟩
example : tests check_d4c2df3fc5cd_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十七条（节选）　主席团常务主席可以对会议日程作必要的调整。
可选行为记录
-/
def check_afc2181346ad_17 : Rule :=
  ⟨"主席团常务主席", "对会议日程作必要的调整", .ordinary⟩
theorem rule_afc2181346ad_17 (e : Evidence) :
    (review check_afc2181346ad_17 e = success check_afc2181346ad_17.mode ↔
      e.scope check_afc2181346ad_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_afc2181346ad_17 e = .yes ∧ e.actionRecord check_afc2181346ad_17.action = .yes) ∧
    (review check_afc2181346ad_17 e = .unused ↔
      e.scope check_afc2181346ad_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_afc2181346ad_17 e, unused_iff check_afc2181346ad_17 e⟩
example : tests check_afc2181346ad_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十条（节选）　利用财政资金设立的研究开发机构、高等院校对其持有的科技成果，可以自主决定采取转让、许可或者作价投资等方式实施转化。
可选行为记录
-/
def check_6fa23c517bf7_20 : Rule :=
  ⟨"利用财政资金设立的研究开发机构、高等院校对其持有的科技成果，", "自主决定采取转让、许可或者作价投资等方式实施转化", .ordinary⟩
theorem rule_6fa23c517bf7_20 (e : Evidence) :
    (review check_6fa23c517bf7_20 e = success check_6fa23c517bf7_20.mode ↔
      e.scope check_6fa23c517bf7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6fa23c517bf7_20 e = .yes ∧ e.actionRecord check_6fa23c517bf7_20.action = .yes) ∧
    (review check_6fa23c517bf7_20 e = .unused ↔
      e.scope check_6fa23c517bf7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6fa23c517bf7_20 e, unused_iff check_6fa23c517bf7_20 e⟩
example : tests check_6fa23c517bf7_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第六条（节选）　经区、县人民政府决定，一般管理区的特定区域可以按照重点管理区进行管理。
可选行为记录
-/
def check_47538edad17c_6 : Rule :=
  ⟨"经区、县人民政府决定，一般管理区的特定区域", "按照重点管理区进行管理", .ordinary⟩
theorem rule_47538edad17c_6 (e : Evidence) :
    (review check_47538edad17c_6 e = success check_47538edad17c_6.mode ↔
      e.scope check_47538edad17c_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_47538edad17c_6 e = .yes ∧ e.actionRecord check_47538edad17c_6.action = .yes) ∧
    (review check_47538edad17c_6 e = .unused ↔
      e.scope check_47538edad17c_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_47538edad17c_6 e, unused_iff check_47538edad17c_6 e⟩
example : tests check_47538edad17c_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第二十条（节选）　接受农业实用技术培训、农业特有工种培训取得相应证书的人员，可以在农业生产中优先获得农业技术推广部门提供的技术支持，依法具备借款条件的优先获得小额低息贷款。
可选行为记录
-/
def check_4cf63227d35b_20 : Rule :=
  ⟨"接受农业实用技术培训、农业特有工种培训取得相应证书的人员，", "在农业生产中优先获得农业技术推广部门提供的技术支持，依法具备借款条件的优先获得小额低息贷款", .ordinary⟩
theorem rule_4cf63227d35b_20 (e : Evidence) :
    (review check_4cf63227d35b_20 e = success check_4cf63227d35b_20.mode ↔
      e.scope check_4cf63227d35b_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4cf63227d35b_20 e = .yes ∧ e.actionRecord check_4cf63227d35b_20.action = .yes) ∧
    (review check_4cf63227d35b_20 e = .unused ↔
      e.scope check_4cf63227d35b_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4cf63227d35b_20 e, unused_iff check_4cf63227d35b_20 e⟩
example : tests check_4cf63227d35b_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十七条（节选）　旁听人可以就听证事项向听证机构提交书面意见。
可选行为记录
-/
def check_e57897d929e7_17 : Rule :=
  ⟨"旁听人", "就听证事项向听证机构提交书面意见", .ordinary⟩
theorem rule_e57897d929e7_17 (e : Evidence) :
    (review check_e57897d929e7_17 e = success check_e57897d929e7_17.mode ↔
      e.scope check_e57897d929e7_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e57897d929e7_17 e = .yes ∧ e.actionRecord check_e57897d929e7_17.action = .yes) ∧
    (review check_e57897d929e7_17 e = .unused ↔
      e.scope check_e57897d929e7_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e57897d929e7_17 e, unused_iff check_e57897d929e7_17 e⟩
example : tests check_e57897d929e7_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十一条（节选）　乡、民族乡、镇的选举工作组可以由乡、民族乡、镇的选举委员会兼任。
可选行为记录
-/
def check_6c08b68ed8d9_11 : Rule :=
  ⟨"乡、民族乡、镇的选举工作组", "由乡、民族乡、镇的选举委员会兼任", .ordinary⟩
theorem rule_6c08b68ed8d9_11 (e : Evidence) :
    (review check_6c08b68ed8d9_11 e = success check_6c08b68ed8d9_11.mode ↔
      e.scope check_6c08b68ed8d9_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6c08b68ed8d9_11 e = .yes ∧ e.actionRecord check_6c08b68ed8d9_11.action = .yes) ∧
    (review check_6c08b68ed8d9_11 e = .unused ↔
      e.scope check_6c08b68ed8d9_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6c08b68ed8d9_11 e, unused_iff check_6c08b68ed8d9_11 e⟩
example : tests check_6c08b68ed8d9_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十二条（节选）　驻在乡、民族乡、镇行政区域内的中央和市属单位的选民，可以只参加区人民代表大会代表的选举，不参加乡、民族乡、镇人民代表大会代表的选举。
可选行为记录
-/
def check_6c08b68ed8d9_22 : Rule :=
  ⟨"驻在乡、民族乡、镇行政区域内的中央和市属单位的选民，", "只参加区人民代表大会代表的选举，不参加乡、民族乡、镇人民代表大会代表的选举", .ordinary⟩
theorem rule_6c08b68ed8d9_22 (e : Evidence) :
    (review check_6c08b68ed8d9_22 e = success check_6c08b68ed8d9_22.mode ↔
      e.scope check_6c08b68ed8d9_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6c08b68ed8d9_22 e = .yes ∧ e.actionRecord check_6c08b68ed8d9_22.action = .yes) ∧
    (review check_6c08b68ed8d9_22 e = .unused ↔
      e.scope check_6c08b68ed8d9_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6c08b68ed8d9_22 e, unused_iff check_6c08b68ed8d9_22 e⟩
example : tests check_6c08b68ed8d9_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十九条（节选）　选区设立登记站，接受选民登记，也可以由工作人员到选民中进行登记。
可选行为记录
-/
def check_6c08b68ed8d9_29 : Rule :=
  ⟨"选区设立登记站，接受选民登记，也", "由工作人员到选民中进行登记", .ordinary⟩
theorem rule_6c08b68ed8d9_29 (e : Evidence) :
    (review check_6c08b68ed8d9_29 e = success check_6c08b68ed8d9_29.mode ↔
      e.scope check_6c08b68ed8d9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6c08b68ed8d9_29 e = .yes ∧ e.actionRecord check_6c08b68ed8d9_29.action = .yes) ∧
    (review check_6c08b68ed8d9_29 e = .unused ↔
      e.scope check_6c08b68ed8d9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6c08b68ed8d9_29 e, unused_iff check_6c08b68ed8d9_29 e⟩
example : tests check_6c08b68ed8d9_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十五条（节选）　个人账户的本金和利息归个人所有，可以结转使用和继承。
可选行为记录
-/
def check_83ad3ddb4c04_25 : Rule :=
  ⟨"个人账户的本金和利息归个人所有，", "结转使用和继承", .ordinary⟩
theorem rule_83ad3ddb4c04_25 (e : Evidence) :
    (review check_83ad3ddb4c04_25 e = success check_83ad3ddb4c04_25.mode ↔
      e.scope check_83ad3ddb4c04_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83ad3ddb4c04_25 e = .yes ∧ e.actionRecord check_83ad3ddb4c04_25.action = .yes) ∧
    (review check_83ad3ddb4c04_25 e = .unused ↔
      e.scope check_83ad3ddb4c04_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83ad3ddb4c04_25 e, unused_iff check_83ad3ddb4c04_25 e⟩
example : tests check_83ad3ddb4c04_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十二条（节选）　信教公民也可以在指定的临时活动地点举行集体宗教活动。
可选行为记录
-/
def check_8b3b780d39d7_32 : Rule :=
  ⟨"信教公民也", "在指定的临时活动地点举行集体宗教活动", .ordinary⟩
theorem rule_8b3b780d39d7_32 (e : Evidence) :
    (review check_8b3b780d39d7_32 e = success check_8b3b780d39d7_32.mode ↔
      e.scope check_8b3b780d39d7_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8b3b780d39d7_32 e = .yes ∧ e.actionRecord check_8b3b780d39d7_32.action = .yes) ∧
    (review check_8b3b780d39d7_32 e = .unused ↔
      e.scope check_8b3b780d39d7_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8b3b780d39d7_32 e, unused_iff check_8b3b780d39d7_32 e⟩
example : tests check_8b3b780d39d7_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十一条（节选）　外国人可以在依法登记的寺观教堂参加宗教活动。
可选行为记录
-/
def check_8b3b780d39d7_51 : Rule :=
  ⟨"外国人", "在依法登记的寺观教堂参加宗教活动", .ordinary⟩
theorem rule_8b3b780d39d7_51 (e : Evidence) :
    (review check_8b3b780d39d7_51 e = success check_8b3b780d39d7_51.mode ↔
      e.scope check_8b3b780d39d7_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8b3b780d39d7_51 e = .yes ∧ e.actionRecord check_8b3b780d39d7_51.action = .yes) ∧
    (review check_8b3b780d39d7_51 e = .unused ↔
      e.scope check_8b3b780d39d7_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8b3b780d39d7_51 e, unused_iff check_8b3b780d39d7_51 e⟩
example : tests check_8b3b780d39d7_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十八条（节选）　根据安排，市人民代表大会代表也可以在本市跨原选举单位开展专题调研。
可选行为记录
-/
def check_05ecc0f8c64e_28 : Rule :=
  ⟨"根据安排，市人民代表大会代表也", "在本市跨原选举单位开展专题调研", .ordinary⟩
theorem rule_05ecc0f8c64e_28 (e : Evidence) :
    (review check_05ecc0f8c64e_28 e = success check_05ecc0f8c64e_28.mode ↔
      e.scope check_05ecc0f8c64e_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_05ecc0f8c64e_28 e = .yes ∧ e.actionRecord check_05ecc0f8c64e_28.action = .yes) ∧
    (review check_05ecc0f8c64e_28 e = .unused ↔
      e.scope check_05ecc0f8c64e_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_05ecc0f8c64e_28 e, unused_iff check_05ecc0f8c64e_28 e⟩
example : tests check_05ecc0f8c64e_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第八条（节选）　台湾同胞投资者在本市投资的财产、工业产权、投资收益和其他合法权益受法律保护，可以依法转让和继承。
可选行为记录
-/
def check_4b8fd15e81d3_8 : Rule :=
  ⟨"台湾同胞投资者在本市投资的财产、工业产权、投资收益和其他合法权益受法律保护，", "依法转让和继承", .ordinary⟩
theorem rule_4b8fd15e81d3_8 (e : Evidence) :
    (review check_4b8fd15e81d3_8 e = success check_4b8fd15e81d3_8.mode ↔
      e.scope check_4b8fd15e81d3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b8fd15e81d3_8 e = .yes ∧ e.actionRecord check_4b8fd15e81d3_8.action = .yes) ∧
    (review check_4b8fd15e81d3_8 e = .unused ↔
      e.scope check_4b8fd15e81d3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b8fd15e81d3_8 e, unused_iff check_4b8fd15e81d3_8 e⟩
example : tests check_4b8fd15e81d3_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十条（节选）　台湾同胞投资者依法获得的投资收益、其他合法收入和清算后的资金，可以依法汇回台湾或者汇往境外。
可选行为记录
-/
def check_4b8fd15e81d3_10 : Rule :=
  ⟨"台湾同胞投资者依法获得的投资收益、其他合法收入和清算后的资金，", "依法汇回台湾或者汇往境外", .ordinary⟩
theorem rule_4b8fd15e81d3_10 (e : Evidence) :
    (review check_4b8fd15e81d3_10 e = success check_4b8fd15e81d3_10.mode ↔
      e.scope check_4b8fd15e81d3_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b8fd15e81d3_10 e = .yes ∧ e.actionRecord check_4b8fd15e81d3_10.action = .yes) ∧
    (review check_4b8fd15e81d3_10 e = .unused ↔
      e.scope check_4b8fd15e81d3_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b8fd15e81d3_10 e, unused_iff check_4b8fd15e81d3_10 e⟩
example : tests check_4b8fd15e81d3_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第九条（节选）　各区人民政府也可以根据实际情况，适当扩大或者缩小设立规模。
可选行为记录
-/
def check_20c636b1e497_9 : Rule :=
  ⟨"各区人民政府也", "根据实际情况，适当扩大或者缩小设立规模", .ordinary⟩
theorem rule_20c636b1e497_9 (e : Evidence) :
    (review check_20c636b1e497_9 e = success check_20c636b1e497_9.mode ↔
      e.scope check_20c636b1e497_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_20c636b1e497_9 e = .yes ∧ e.actionRecord check_20c636b1e497_9.action = .yes) ∧
    (review check_20c636b1e497_9 e = .unused ↔
      e.scope check_20c636b1e497_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_20c636b1e497_9 e, unused_iff check_20c636b1e497_9 e⟩
example : tests check_20c636b1e497_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十六条（节选）　经村民会议授权，村民代表会议可以听取村民委员会有关工作的报告，对其工作进行监督。
可选行为记录
-/
def check_0cb8576f97a7_16 : Rule :=
  ⟨"经村民会议授权，村民代表会议", "听取村民委员会有关工作的报告，对其工作进行监督", .ordinary⟩
theorem rule_0cb8576f97a7_16 (e : Evidence) :
    (review check_0cb8576f97a7_16 e = success check_0cb8576f97a7_16.mode ↔
      e.scope check_0cb8576f97a7_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0cb8576f97a7_16 e = .yes ∧ e.actionRecord check_0cb8576f97a7_16.action = .yes) ∧
    (review check_0cb8576f97a7_16 e = .unused ↔
      e.scope check_0cb8576f97a7_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0cb8576f97a7_16 e, unused_iff check_0cb8576f97a7_16 e⟩
example : tests check_0cb8576f97a7_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三条（节选）　市审计机关对区、县审计机关审计管辖范围内的重大审计事项，可以直接进行审计。
可选行为记录
-/
def check_6a4c89ac941f_3 : Rule :=
  ⟨"市审计机关对区、县审计机关审计管辖范围内的重大审计事项，", "直接进行审计", .ordinary⟩
theorem rule_6a4c89ac941f_3 (e : Evidence) :
    (review check_6a4c89ac941f_3 e = success check_6a4c89ac941f_3.mode ↔
      e.scope check_6a4c89ac941f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a4c89ac941f_3 e = .yes ∧ e.actionRecord check_6a4c89ac941f_3.action = .yes) ∧
    (review check_6a4c89ac941f_3 e = .unused ↔
      e.scope check_6a4c89ac941f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a4c89ac941f_3 e, unused_iff check_6a4c89ac941f_3 e⟩
example : tests check_6a4c89ac941f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十条（节选）　审计机关对预算管理或者国有资产管理使用等与财政收支有关的特定事项，可以向有关单位或者部门进行专项审计调查。
可选行为记录
-/
def check_6a4c89ac941f_10 : Rule :=
  ⟨"审计机关对预算管理或者国有资产管理使用等与财政收支有关的特定事项，", "向有关单位或者部门进行专项审计调查", .ordinary⟩
theorem rule_6a4c89ac941f_10 (e : Evidence) :
    (review check_6a4c89ac941f_10 e = success check_6a4c89ac941f_10.mode ↔
      e.scope check_6a4c89ac941f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a4c89ac941f_10 e = .yes ∧ e.actionRecord check_6a4c89ac941f_10.action = .yes) ∧
    (review check_6a4c89ac941f_10 e = .unused ↔
      e.scope check_6a4c89ac941f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a4c89ac941f_10 e, unused_iff check_6a4c89ac941f_10 e⟩
example : tests check_6a4c89ac941f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十条（节选）　其他建设工程的招标投标活动，也可以在建设工程交易市场内进行。
可选行为记录
-/
def check_11269947277d_20 : Rule :=
  ⟨"其他建设工程的招标投标活动，也", "在建设工程交易市场内进行", .ordinary⟩
theorem rule_11269947277d_20 (e : Evidence) :
    (review check_11269947277d_20 e = success check_11269947277d_20.mode ↔
      e.scope check_11269947277d_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_11269947277d_20 e = .yes ∧ e.actionRecord check_11269947277d_20.action = .yes) ∧
    (review check_11269947277d_20 e = .unused ↔
      e.scope check_11269947277d_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_11269947277d_20 e, unused_iff check_11269947277d_20 e⟩
example : tests check_11269947277d_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十二条（节选）　京津冀社会保障卡持卡人可以持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具。
可选行为记录
-/
def check_40bc20663135_12 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具", .ordinary⟩
theorem rule_40bc20663135_12 (e : Evidence) :
    (review check_40bc20663135_12 e = success check_40bc20663135_12.mode ↔
      e.scope check_40bc20663135_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_40bc20663135_12 e = .yes ∧ e.actionRecord check_40bc20663135_12.action = .yes) ∧
    (review check_40bc20663135_12 e = .unused ↔
      e.scope check_40bc20663135_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_40bc20663135_12 e, unused_iff check_40bc20663135_12 e⟩
example : tests check_40bc20663135_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三十七条（节选）　本市与北京市、河北省探索建立新车抽检抽查协同机制，可以协同对新生产、销售机动车和非道路移动机械大气污染物排放状况进行监督检查。
可选行为记录
-/
def check_2f951d25b636_37 : Rule :=
  ⟨"本市与北京市、河北省探索建立新车抽检抽查协同机制，", "协同对新生产、销售机动车和非道路移动机械大气污染物排放状况进行监督检查", .ordinary⟩
theorem rule_2f951d25b636_37 (e : Evidence) :
    (review check_2f951d25b636_37 e = success check_2f951d25b636_37.mode ↔
      e.scope check_2f951d25b636_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2f951d25b636_37 e = .yes ∧ e.actionRecord check_2f951d25b636_37.action = .yes) ∧
    (review check_2f951d25b636_37 e = .unused ↔
      e.scope check_2f951d25b636_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2f951d25b636_37 e, unused_iff check_2f951d25b636_37 e⟩
example : tests check_2f951d25b636_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三十六条（节选）　法律援助人员承办案件，可以根据需要依法向有关单位或者个人调查与承办案件有关的情况，收集与承办案件有关的材料，并请求法律援助机构出具必要的证明文件或者与有关单位进行协调。
可选行为记录
-/
def check_8a4910fa2c92_36 : Rule :=
  ⟨"法律援助人员承办案件，", "根据需要依法向有关单位或者个人调查与承办案件有关的情况，收集与承办案件有关的材料，并请求法律援助机构出具必要的证明文件或者与有关单位进行协调", .ordinary⟩
theorem rule_8a4910fa2c92_36 (e : Evidence) :
    (review check_8a4910fa2c92_36 e = success check_8a4910fa2c92_36.mode ↔
      e.scope check_8a4910fa2c92_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8a4910fa2c92_36 e = .yes ∧ e.actionRecord check_8a4910fa2c92_36.action = .yes) ∧
    (review check_8a4910fa2c92_36 e = .unused ↔
      e.scope check_8a4910fa2c92_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8a4910fa2c92_36 e, unused_iff check_8a4910fa2c92_36 e⟩
example : tests check_8a4910fa2c92_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十六条（节选）　国家机关、公共服务机构以及机场、车站、公园、景区等公共场所的经营管理者在其管理或者经营区域内，可以运用户外广告牌、电子显示屏、移动电视屏、公示宣传栏等设备设施，开展公益法治宣传教育。
可选行为记录
-/
def check_aac27703cae1_26 : Rule :=
  ⟨"国家机关、公共服务机构以及机场、车站、公园、景区等公共场所的经营管理者在其管理或者经营区域内，", "运用户外广告牌、电子显示屏、移动电视屏、公示宣传栏等设备设施，开展公益法治宣传教育", .ordinary⟩
theorem rule_aac27703cae1_26 (e : Evidence) :
    (review check_aac27703cae1_26 e = success check_aac27703cae1_26.mode ↔
      e.scope check_aac27703cae1_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aac27703cae1_26 e = .yes ∧ e.actionRecord check_aac27703cae1_26.action = .yes) ∧
    (review check_aac27703cae1_26 e = .unused ↔
      e.scope check_aac27703cae1_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aac27703cae1_26 e, unused_iff check_aac27703cae1_26 e⟩
example : tests check_aac27703cae1_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十条（节选）　根据不同的用海性质或者情形，海域使用金可以按照国家有关规定一次缴纳或者按年度逐年缴纳。
可选行为记录
-/
def check_8d1b01266d62_30 : Rule :=
  ⟨"根据不同的用海性质或者情形，海域使用金", "按照国家有关规定一次缴纳或者按年度逐年缴纳", .ordinary⟩
theorem rule_8d1b01266d62_30 (e : Evidence) :
    (review check_8d1b01266d62_30 e = success check_8d1b01266d62_30.mode ↔
      e.scope check_8d1b01266d62_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8d1b01266d62_30 e = .yes ∧ e.actionRecord check_8d1b01266d62_30.action = .yes) ∧
    (review check_8d1b01266d62_30 e = .unused ↔
      e.scope check_8d1b01266d62_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8d1b01266d62_30 e, unused_iff check_8d1b01266d62_30 e⟩
example : tests check_8d1b01266d62_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十一条（节选）　职业学校和企业联合招收学生，以工学结合的方式进行学徒培养的，职业学校可以按照学徒培养协议支付企业人才培养成本，与企业共同确定培养方案，开发教学资源，实行订单式人才培养。
可选行为记录
-/
def check_d81165adba48_21 : Rule :=
  ⟨"职业学校和企业联合招收学生，以工学结合的方式进行学徒培养的，职业学校", "按照学徒培养协议支付企业人才培养成本，与企业共同确定培养方案，开发教学资源，实行订单式人才培养", .ordinary⟩
theorem rule_d81165adba48_21 (e : Evidence) :
    (review check_d81165adba48_21 e = success check_d81165adba48_21.mode ↔
      e.scope check_d81165adba48_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d81165adba48_21 e = .yes ∧ e.actionRecord check_d81165adba48_21.action = .yes) ∧
    (review check_d81165adba48_21 e = .unused ↔
      e.scope check_d81165adba48_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d81165adba48_21 e, unused_iff check_d81165adba48_21 e⟩
example : tests check_d81165adba48_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十一条（节选）　地方教育附加可以用于补充公办职业教育公用支出、职业教育集团、产教联合体运行、职业培训，以及职业教育重大项目、重大平台建设、重大活动经费等教育事业发展支出。
可选行为记录
-/
def check_8b2b9d4ca953_51 : Rule :=
  ⟨"地方教育附加", "用于补充公办职业教育公用支出、职业教育集团、产教联合体运行、职业培训，以及职业教育重大项目、重大平台建设、重大活动经费等教育事业发展支出", .ordinary⟩
theorem rule_8b2b9d4ca953_51 (e : Evidence) :
    (review check_8b2b9d4ca953_51 e = success check_8b2b9d4ca953_51.mode ↔
      e.scope check_8b2b9d4ca953_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8b2b9d4ca953_51 e = .yes ∧ e.actionRecord check_8b2b9d4ca953_51.action = .yes) ∧
    (review check_8b2b9d4ca953_51 e = .unused ↔
      e.scope check_8b2b9d4ca953_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8b2b9d4ca953_51 e, unused_iff check_8b2b9d4ca953_51 e⟩
example : tests check_8b2b9d4ca953_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
