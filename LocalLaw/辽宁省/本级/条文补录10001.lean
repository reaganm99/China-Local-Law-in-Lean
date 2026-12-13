import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十九条（节选）　自贸试验区应当坚持运用法治方式在行政体制、管理机制、投资、贸易、金融等各领域推动改革创新。
义务限定核对·原则要求
-/
def check_717d784f77f3_49 : Rule :=
  ⟨"自贸试验区应当", .principle, "坚持运用法治方式在行政体制、管理机制、投资、贸易、金融等各领域推动改革创新"⟩
theorem rule_717d784f77f3_49 (e : Evidence) :
    (review check_717d784f77f3_49 e = .matched ↔
      e.scope check_717d784f77f3_49.context = .yes ∧ e.linked = .yes ∧
      e.action check_717d784f77f3_49.conduct = .yes ∧ e.qualification check_717d784f77f3_49.aspect check_717d784f77f3_49.conduct = .yes) ∧
    (review check_717d784f77f3_49 e = .wrongQualification ↔
      e.scope check_717d784f77f3_49.context = .yes ∧ e.linked = .yes ∧
      e.action check_717d784f77f3_49.conduct = .yes ∧ e.qualification check_717d784f77f3_49.aspect check_717d784f77f3_49.conduct = .no) :=
  outcomes check_717d784f77f3_49 e
example : tests check_717d784f77f3_49 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十三条（节选）　省人大常委会代表工作机构每年年中应当对代表建议、批评和意见的办理工作情况进行检查。
义务限定核对·所涉对象
-/
def check_e9a340d2d2fb_23 : Rule :=
  ⟨"省人大常委会代表工作机构每年年中应当", .target, "对代表建议、批评和意见的办理工作情况进行检查"⟩
theorem rule_e9a340d2d2fb_23 (e : Evidence) :
    (review check_e9a340d2d2fb_23 e = .matched ↔
      e.scope check_e9a340d2d2fb_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9a340d2d2fb_23.conduct = .yes ∧ e.qualification check_e9a340d2d2fb_23.aspect check_e9a340d2d2fb_23.conduct = .yes) ∧
    (review check_e9a340d2d2fb_23 e = .wrongQualification ↔
      e.scope check_e9a340d2d2fb_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9a340d2d2fb_23.conduct = .yes ∧ e.qualification check_e9a340d2d2fb_23.aspect check_e9a340d2d2fb_23.conduct = .no) :=
  outcomes check_e9a340d2d2fb_23 e
example : tests check_e9a340d2d2fb_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第五条（节选）　代表议案应当在规定的时间内提出。
义务限定核对·时间地点或场合
-/
def check_a0b54798f6c9_5 : Rule :=
  ⟨"代表议案应当", .occasion, "在规定的时间内提出"⟩
theorem rule_a0b54798f6c9_5 (e : Evidence) :
    (review check_a0b54798f6c9_5 e = .matched ↔
      e.scope check_a0b54798f6c9_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0b54798f6c9_5.conduct = .yes ∧ e.qualification check_a0b54798f6c9_5.aspect check_a0b54798f6c9_5.conduct = .yes) ∧
    (review check_a0b54798f6c9_5 e = .wrongQualification ↔
      e.scope check_a0b54798f6c9_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0b54798f6c9_5.conduct = .yes ∧ e.qualification check_a0b54798f6c9_5.aspect check_a0b54798f6c9_5.conduct = .no) :=
  outcomes check_a0b54798f6c9_5 e
example : tests check_a0b54798f6c9_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第三条（节选）　街道人大工委应当坚持中国共产党的领导，坚持人民主体地位，践行全过程人民民主，围绕中心、服务大局，依法开展工作。
义务限定核对·原则要求
-/
def check_d6cbd0c27456_3 : Rule :=
  ⟨"街道人大工委应当", .principle, "坚持中国共产党的领导，坚持人民主体地位，践行全过程人民民主，围绕中心、服务大局，依法开展工作"⟩
theorem rule_d6cbd0c27456_3 (e : Evidence) :
    (review check_d6cbd0c27456_3 e = .matched ↔
      e.scope check_d6cbd0c27456_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d6cbd0c27456_3.conduct = .yes ∧ e.qualification check_d6cbd0c27456_3.aspect check_d6cbd0c27456_3.conduct = .yes) ∧
    (review check_d6cbd0c27456_3 e = .wrongQualification ↔
      e.scope check_d6cbd0c27456_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d6cbd0c27456_3.conduct = .yes ∧ e.qualification check_d6cbd0c27456_3.aspect check_d6cbd0c27456_3.conduct = .no) :=
  outcomes check_d6cbd0c27456_3 e
example : tests check_d6cbd0c27456_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十八条（节选）　幼儿园应当依法与教职工签订劳动合同或者聘用合同，依法保障教职工的工资、福利待遇和其他合法权益，并为教职工缴纳社会保险费。
义务限定核对·依据或标准
-/
def check_c9f258317277_18 : Rule :=
  ⟨"幼儿园应当", .basis, "依法与教职工签订劳动合同或者聘用合同，依法保障教职工的工资、福利待遇和其他合法权益，并为教职工缴纳社会保险费"⟩
theorem rule_c9f258317277_18 (e : Evidence) :
    (review check_c9f258317277_18 e = .matched ↔
      e.scope check_c9f258317277_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9f258317277_18.conduct = .yes ∧ e.qualification check_c9f258317277_18.aspect check_c9f258317277_18.conduct = .yes) ∧
    (review check_c9f258317277_18 e = .wrongQualification ↔
      e.scope check_c9f258317277_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9f258317277_18.conduct = .yes ∧ e.qualification check_c9f258317277_18.aspect check_c9f258317277_18.conduct = .no) :=
  outcomes check_c9f258317277_18 e
example : tests check_c9f258317277_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十九条（节选）　国家机关、公共服务机构的服务大厅和服务窗口应当运用电子显示屏、触摸屏等设施进行公益法治宣传教育。
义务限定核对·行为方式
-/
def check_5723ff26baf8_29 : Rule :=
  ⟨"国家机关、公共服务机构的服务大厅和服务窗口应当", .means, "运用电子显示屏、触摸屏等设施进行公益法治宣传教育"⟩
theorem rule_5723ff26baf8_29 (e : Evidence) :
    (review check_5723ff26baf8_29 e = .matched ↔
      e.scope check_5723ff26baf8_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5723ff26baf8_29.conduct = .yes ∧ e.qualification check_5723ff26baf8_29.aspect check_5723ff26baf8_29.conduct = .yes) ∧
    (review check_5723ff26baf8_29 e = .wrongQualification ↔
      e.scope check_5723ff26baf8_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5723ff26baf8_29.conduct = .yes ∧ e.qualification check_5723ff26baf8_29.aspect check_5723ff26baf8_29.conduct = .no) :=
  outcomes check_5723ff26baf8_29 e
example : tests check_5723ff26baf8_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第十七条（节选）　对未纳入国家公园、自然保护区或者自然公园的湿地，市、县人民政府应当根据湿地资源状况，因地制宜采取适当措施加强保护。
义务限定核对·依据或标准
-/
def check_bf7631348d3d_17 : Rule :=
  ⟨"对未纳入国家公园、自然保护区或者自然公园的湿地，市、县人民政府应当", .basis, "根据湿地资源状况，因地制宜采取适当措施加强保护"⟩
theorem rule_bf7631348d3d_17 (e : Evidence) :
    (review check_bf7631348d3d_17 e = .matched ↔
      e.scope check_bf7631348d3d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf7631348d3d_17.conduct = .yes ∧ e.qualification check_bf7631348d3d_17.aspect check_bf7631348d3d_17.conduct = .yes) ∧
    (review check_bf7631348d3d_17 e = .wrongQualification ↔
      e.scope check_bf7631348d3d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf7631348d3d_17.conduct = .yes ∧ e.qualification check_bf7631348d3d_17.aspect check_bf7631348d3d_17.conduct = .no) :=
  outcomes check_bf7631348d3d_17 e
example : tests check_bf7631348d3d_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十二条（节选）　省和泥炭沼泽湿地所在地市、县人民政府应当根据泥炭沼泽湿地的类型、发育状况和退化程度等，因地制宜编制泥炭沼泽湿地修复方案，采取有效措施对泥炭沼泽湿地进行修复。
义务限定核对·依据或标准
-/
def check_bf7631348d3d_32 : Rule :=
  ⟨"省和泥炭沼泽湿地所在地市、县人民政府应当", .basis, "根据泥炭沼泽湿地的类型、发育状况和退化程度等，因地制宜编制泥炭沼泽湿地修复方案，采取有效措施对泥炭沼泽湿地进行修复"⟩
theorem rule_bf7631348d3d_32 (e : Evidence) :
    (review check_bf7631348d3d_32 e = .matched ↔
      e.scope check_bf7631348d3d_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf7631348d3d_32.conduct = .yes ∧ e.qualification check_bf7631348d3d_32.aspect check_bf7631348d3d_32.conduct = .yes) ∧
    (review check_bf7631348d3d_32 e = .wrongQualification ↔
      e.scope check_bf7631348d3d_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_bf7631348d3d_32.conduct = .yes ∧ e.qualification check_bf7631348d3d_32.aspect check_bf7631348d3d_32.conduct = .no) :=
  outcomes check_bf7631348d3d_32 e
example : tests check_bf7631348d3d_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十七条（节选）　科协的经费应当用于本条例和科协章程所规定的各项业务活动的开展。
义务限定核对·用途限定
-/
def check_a273af02f0cb_27 : Rule :=
  ⟨"科协的经费应当", .purpose, "用于本条例和科协章程所规定的各项业务活动的开展"⟩
theorem rule_a273af02f0cb_27 (e : Evidence) :
    (review check_a273af02f0cb_27 e = .matched ↔
      e.scope check_a273af02f0cb_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_a273af02f0cb_27.conduct = .yes ∧ e.qualification check_a273af02f0cb_27.aspect check_a273af02f0cb_27.conduct = .yes) ∧
    (review check_a273af02f0cb_27 e = .wrongQualification ↔
      e.scope check_a273af02f0cb_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_a273af02f0cb_27.conduct = .yes ∧ e.qualification check_a273af02f0cb_27.aspect check_a273af02f0cb_27.conduct = .no) :=
  outcomes check_a273af02f0cb_27 e
example : tests check_a273af02f0cb_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十八条（节选）　制造计量器具，必须在计量器具或者包装物上如实标注厂名、厂址。
义务限定核对·时间地点或场合
-/
def check_f7b27afeea21_18 : Rule :=
  ⟨"制造计量器具，必须", .occasion, "在计量器具或者包装物上如实标注厂名、厂址"⟩
theorem rule_f7b27afeea21_18 (e : Evidence) :
    (review check_f7b27afeea21_18 e = .matched ↔
      e.scope check_f7b27afeea21_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7b27afeea21_18.conduct = .yes ∧ e.qualification check_f7b27afeea21_18.aspect check_f7b27afeea21_18.conduct = .yes) ∧
    (review check_f7b27afeea21_18 e = .wrongQualification ↔
      e.scope check_f7b27afeea21_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7b27afeea21_18.conduct = .yes ∧ e.qualification check_f7b27afeea21_18.aspect check_f7b27afeea21_18.conduct = .no) :=
  outcomes check_f7b27afeea21_18 e
example : tests check_f7b27afeea21_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十五条（节选）　从事道路运输的车辆应当按照有关规定装置营业标志。
义务限定核对·依据或标准
-/
def check_6d5bdf5144eb_15 : Rule :=
  ⟨"从事道路运输的车辆应当", .basis, "按照有关规定装置营业标志"⟩
theorem rule_6d5bdf5144eb_15 (e : Evidence) :
    (review check_6d5bdf5144eb_15 e = .matched ↔
      e.scope check_6d5bdf5144eb_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_6d5bdf5144eb_15.conduct = .yes ∧ e.qualification check_6d5bdf5144eb_15.aspect check_6d5bdf5144eb_15.conduct = .yes) ∧
    (review check_6d5bdf5144eb_15 e = .wrongQualification ↔
      e.scope check_6d5bdf5144eb_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_6d5bdf5144eb_15.conduct = .yes ∧ e.qualification check_6d5bdf5144eb_15.aspect check_6d5bdf5144eb_15.conduct = .no) :=
  outcomes check_6d5bdf5144eb_15 e
example : tests check_6d5bdf5144eb_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十六条（节选）　黑土地保护情况应当作为耕地保护和粮食安全责任目标考核的重要内容。
义务限定核对·用途限定
-/
def check_84b33b841b09_26 : Rule :=
  ⟨"黑土地保护情况应当", .purpose, "作为耕地保护和粮食安全责任目标考核的重要内容"⟩
theorem rule_84b33b841b09_26 (e : Evidence) :
    (review check_84b33b841b09_26 e = .matched ↔
      e.scope check_84b33b841b09_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_84b33b841b09_26.conduct = .yes ∧ e.qualification check_84b33b841b09_26.aspect check_84b33b841b09_26.conduct = .yes) ∧
    (review check_84b33b841b09_26 e = .wrongQualification ↔
      e.scope check_84b33b841b09_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_84b33b841b09_26.conduct = .yes ∧ e.qualification check_84b33b841b09_26.aspect check_84b33b841b09_26.conduct = .no) :=
  outcomes check_84b33b841b09_26 e
example : tests check_84b33b841b09_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
