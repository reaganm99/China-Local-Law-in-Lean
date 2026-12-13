import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十条（节选）　质询案按照主席团的决定由受质询机关的负责人在主席团会议、有关的专门委员会会议或者有关的代表团会议上口头答复，或者由受质询的机关书面答复。
转引依据与办理记录
-/
def check_12b985e4e692_50 : Rule :=
  ⟨"质询案", "主席团的决定", "由受质询机关的负责人在主席团会议、有关的专门委员会会议或者有关的代表团会议上口头答复，或者由受质询的机关书面答复", .direct⟩
theorem rule_12b985e4e692_50 (e : Evidence) :
    documented check_12b985e4e692_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_12b985e4e692_50.matter = .yes ∧
      e.identified check_12b985e4e692_50.basis = .yes ∧ e.fits check_12b985e4e692_50.matter check_12b985e4e692_50.basis = .yes ∧
      condition check_12b985e4e692_50.mode e = true ∧ e.performed check_12b985e4e692_50.basis check_12b985e4e692_50.action = .yes :=
  documented_iff check_12b985e4e692_50 e
example : tests check_12b985e4e692_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第二十一条（节选）　公众参与民族自治地方自治条例和单行条例制定活动，参照本办法执行。
参照依据与可比性记录
-/
def check_cd1a8c50214a_21 : Rule :=
  ⟨"公众参与民族自治地方自治条例和单行条例制定活动，", "本办法", "执行", .reference⟩
theorem rule_cd1a8c50214a_21 (e : Evidence) :
    documented check_cd1a8c50214a_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd1a8c50214a_21.matter = .yes ∧
      e.identified check_cd1a8c50214a_21.basis = .yes ∧ e.fits check_cd1a8c50214a_21.matter check_cd1a8c50214a_21.basis = .yes ∧
      condition check_cd1a8c50214a_21.mode e = true ∧ e.performed check_cd1a8c50214a_21.basis check_cd1a8c50214a_21.action = .yes :=
  documented_iff check_cd1a8c50214a_21 e
example : tests check_cd1a8c50214a_21 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第十六条（节选）　人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、专项审查、联合审查和移送审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_d8449a05defa_16 : Rule :=
  ⟨"人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、专项审查、联合审查和移送审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_d8449a05defa_16 (e : Evidence) :
    documented check_d8449a05defa_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_d8449a05defa_16.matter = .yes ∧
      e.identified check_d8449a05defa_16.basis = .yes ∧ e.fits check_d8449a05defa_16.matter check_d8449a05defa_16.basis = .yes ∧
      condition check_d8449a05defa_16.mode e = true ∧ e.performed check_d8449a05defa_16.basis check_d8449a05defa_16.action = .yes :=
  documented_iff check_d8449a05defa_16 e
example : tests check_d8449a05defa_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十六条（节选）　县级以上人民政府地震工作主管部门或者机构会同有关部门对应当进行地震安全性评价的建设工程进行检查，对不符合抗震设防要求的，按照国家有关规定进行处理。
转引依据与办理记录
-/
def check_d934c067feff_26 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门或者机构会同有关部门对应当进行地震安全性评价的建设工程进行检查，对不符合抗震设防要求的，", "国家有关规定", "进行处理", .direct⟩
theorem rule_d934c067feff_26 (e : Evidence) :
    documented check_d934c067feff_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_d934c067feff_26.matter = .yes ∧
      e.identified check_d934c067feff_26.basis = .yes ∧ e.fits check_d934c067feff_26.matter check_d934c067feff_26.basis = .yes ∧
      condition check_d934c067feff_26.mode e = true ∧ e.performed check_d934c067feff_26.basis check_d934c067feff_26.action = .yes :=
  documented_iff check_d934c067feff_26 e
example : tests check_d934c067feff_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五条（节选）　驻甘肃省的人民解放军，按照《中国人民解放军选举全国人民代表大会和地方各级人民代表大会代表的办法》，选举出席省、设区的市、自治州、不设区的市、市辖区、县、自治县的人民代表大会的代表。
转引依据与办理记录
-/
def check_c41837ddbaee_5 : Rule :=
  ⟨"驻甘肃省的人民解放军，", "《中国人民解放军选举全国人民代表大会和地方各级人民代表大会代表的办法》", "选举出席省、设区的市、自治州、不设区的市、市辖区、县、自治县的人民代表大会的代表", .direct⟩
theorem rule_c41837ddbaee_5 (e : Evidence) :
    documented check_c41837ddbaee_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_c41837ddbaee_5.matter = .yes ∧
      e.identified check_c41837ddbaee_5.basis = .yes ∧ e.fits check_c41837ddbaee_5.matter check_c41837ddbaee_5.basis = .yes ∧
      condition check_c41837ddbaee_5.mode e = true ∧ e.performed check_c41837ddbaee_5.basis check_c41837ddbaee_5.action = .yes :=
  documented_iff check_c41837ddbaee_5 e
example : tests check_c41837ddbaee_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第五条（节选）　鼓励和支持广告行业组织依照法律、法规和章程的规定，加强行业自律，促进行业发展，引导会员依法从事广告活动，推动广告行业诚信建设。
转引依据与办理记录
-/
def check_78669e779933_5 : Rule :=
  ⟨"鼓励和支持广告行业组织", "法律、法规和章程的规定", "加强行业自律，促进行业发展，引导会员依法从事广告活动，推动广告行业诚信建设", .direct⟩
theorem rule_78669e779933_5 (e : Evidence) :
    documented check_78669e779933_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_78669e779933_5.matter = .yes ∧
      e.identified check_78669e779933_5.basis = .yes ∧ e.fits check_78669e779933_5.matter check_78669e779933_5.basis = .yes ∧
      condition check_78669e779933_5.mode e = true ∧ e.performed check_78669e779933_5.basis check_78669e779933_5.action = .yes :=
  documented_iff check_78669e779933_5 e
example : tests check_78669e779933_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十条（节选）　紧急情况下需要在前款规定的区域抢修铁路、公路、水工程等，建设单位事后应当及时按照国家规定的水土流失防治相关标准进行治理。
转引依据与办理记录
-/
def check_bf5fd5d5fa35_20 : Rule :=
  ⟨"紧急情况下需要在前款规定的区域抢修铁路、公路、水工程等，建设单位事后应当及时", "国家规定的水土流失防治相关标准", "进行治理", .direct⟩
theorem rule_bf5fd5d5fa35_20 (e : Evidence) :
    documented check_bf5fd5d5fa35_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf5fd5d5fa35_20.matter = .yes ∧
      e.identified check_bf5fd5d5fa35_20.basis = .yes ∧ e.fits check_bf5fd5d5fa35_20.matter check_bf5fd5d5fa35_20.basis = .yes ∧
      condition check_bf5fd5d5fa35_20.mode e = true ∧ e.performed check_bf5fd5d5fa35_20.basis check_bf5fd5d5fa35_20.action = .yes :=
  documented_iff check_bf5fd5d5fa35_20 e
example : tests check_bf5fd5d5fa35_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第六十四条（节选）　农民购买、使用直接用于农业生产的生产资料参照《中华人民共和国消费者权益保护法》执行。
参照依据与可比性记录
-/
def check_f0d85173c229_64 : Rule :=
  ⟨"农民购买、使用直接用于农业生产的生产资料", "《中华人民共和国消费者权益保护法》", "执行", .reference⟩
theorem rule_f0d85173c229_64 (e : Evidence) :
    documented check_f0d85173c229_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_f0d85173c229_64.matter = .yes ∧
      e.identified check_f0d85173c229_64.basis = .yes ∧ e.fits check_f0d85173c229_64.matter check_f0d85173c229_64.basis = .yes ∧
      condition check_f0d85173c229_64.mode e = true ∧ e.performed check_f0d85173c229_64.basis check_f0d85173c229_64.action = .yes :=
  documented_iff check_f0d85173c229_64 e
example : tests check_f0d85173c229_64 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十四条（节选）　撤换或者罢免职工代表，依据选举职工代表的程序进行。
转引依据与办理记录
-/
def check_90463e8bf2b2_14 : Rule :=
  ⟨"撤换或者罢免职工代表，", "选举职工代表的程序", "进行", .direct⟩
theorem rule_90463e8bf2b2_14 (e : Evidence) :
    documented check_90463e8bf2b2_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_90463e8bf2b2_14.matter = .yes ∧
      e.identified check_90463e8bf2b2_14.basis = .yes ∧ e.fits check_90463e8bf2b2_14.matter check_90463e8bf2b2_14.basis = .yes ∧
      condition check_90463e8bf2b2_14.mode e = true ∧ e.performed check_90463e8bf2b2_14.basis check_90463e8bf2b2_14.action = .yes :=
  documented_iff check_90463e8bf2b2_14 e
example : tests check_90463e8bf2b2_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十条（节选）　跨行政区域自然保护区的建立，由有关行政区域的人民政府协商一致后，共同提出申请，按照本条例第九条规定的程序报批。
转引依据与办理记录
-/
def check_a20a495ffee9_10 : Rule :=
  ⟨"跨行政区域自然保护区的建立，由有关行政区域的人民政府协商一致后，共同提出申请，", "本条例第九条规定的程序", "报批", .direct⟩
theorem rule_a20a495ffee9_10 (e : Evidence) :
    documented check_a20a495ffee9_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_a20a495ffee9_10.matter = .yes ∧
      e.identified check_a20a495ffee9_10.basis = .yes ∧ e.fits check_a20a495ffee9_10.matter check_a20a495ffee9_10.basis = .yes ∧
      condition check_a20a495ffee9_10.mode e = true ∧ e.performed check_a20a495ffee9_10.basis check_a20a495ffee9_10.action = .yes :=
  documented_iff check_a20a495ffee9_10 e
example : tests check_a20a495ffee9_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十二条（节选）　变更或者解除集体合同依照本条例规定的集体协商程序进行。
转引依据与办理记录
-/
def check_b260650b176f_32 : Rule :=
  ⟨"变更或者解除集体合同", "本条例规定的集体协商程序", "进行", .direct⟩
theorem rule_b260650b176f_32 (e : Evidence) :
    documented check_b260650b176f_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_b260650b176f_32.matter = .yes ∧
      e.identified check_b260650b176f_32.basis = .yes ∧ e.fits check_b260650b176f_32.matter check_b260650b176f_32.basis = .yes ∧
      condition check_b260650b176f_32.mode e = true ∧ e.performed check_b260650b176f_32.basis check_b260650b176f_32.action = .yes :=
  documented_iff check_b260650b176f_32 e
example : tests check_b260650b176f_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
