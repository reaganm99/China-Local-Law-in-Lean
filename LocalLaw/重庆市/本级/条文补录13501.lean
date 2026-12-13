import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十九条（节选）　区、县（自治县）和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，参照本条例规定执行。
参照依据与可比性记录
-/
def check_4dde4c1cf394_39 : Rule :=
  ⟨"区、县（自治县）和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，", "本条例规定", "执行", .reference⟩
theorem rule_4dde4c1cf394_39 (e : Evidence) :
    documented check_4dde4c1cf394_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_4dde4c1cf394_39.matter = .yes ∧
      e.identified check_4dde4c1cf394_39.basis = .yes ∧ e.fits check_4dde4c1cf394_39.matter check_4dde4c1cf394_39.basis = .yes ∧
      condition check_4dde4c1cf394_39.mode e = true ∧ e.performed check_4dde4c1cf394_39.basis check_4dde4c1cf394_39.action = .yes :=
  documented_iff check_4dde4c1cf394_39 e
example : tests check_4dde4c1cf394_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第三十二条（节选）　区县（自治县）和乡、民族乡、镇人民代表大会代表议案工作，结合本地实际，参照本条例规定执行。
参照依据与可比性记录
-/
def check_60e5784da9e6_32 : Rule :=
  ⟨"区县（自治县）和乡、民族乡、镇人民代表大会代表议案工作，结合本地实际，", "本条例规定", "执行", .reference⟩
theorem rule_60e5784da9e6_32 (e : Evidence) :
    documented check_60e5784da9e6_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_60e5784da9e6_32.matter = .yes ∧
      e.identified check_60e5784da9e6_32.basis = .yes ∧ e.fits check_60e5784da9e6_32.matter check_60e5784da9e6_32.basis = .yes ∧
      condition check_60e5784da9e6_32.mode e = true ∧ e.performed check_60e5784da9e6_32.basis check_60e5784da9e6_32.action = .yes :=
  documented_iff check_60e5784da9e6_32 e
example : tests check_60e5784da9e6_32 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十六条（节选）　对违反本规定的相关机关及责任人员，依照《中华人民共和国各级人民代表大会常务委员会监督法》、《重庆市实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》等法律、法规的规定处理。
转引依据与办理记录
-/
def check_2fd623423ffc_16 : Rule :=
  ⟨"对违反本规定的相关机关及责任人员，", "《中华人民共和国各级人民代表大会常务委员会监督法》、《重庆市实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》等法律、法规的规定", "处理", .direct⟩
theorem rule_2fd623423ffc_16 (e : Evidence) :
    documented check_2fd623423ffc_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_2fd623423ffc_16.matter = .yes ∧
      e.identified check_2fd623423ffc_16.basis = .yes ∧ e.fits check_2fd623423ffc_16.matter check_2fd623423ffc_16.basis = .yes ∧
      condition check_2fd623423ffc_16.mode e = true ∧ e.performed check_2fd623423ffc_16.basis check_2fd623423ffc_16.action = .yes :=
  documented_iff check_2fd623423ffc_16 e
example : tests check_2fd623423ffc_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十八条（节选）　违反本条例规定，在优化营商环境工作中有失职、渎职或者损害营商环境行为，依法应当承担法律责任的，依照有关法律、法规规定予以处理。
转引依据与办理记录
-/
def check_f5a18c8da102_78 : Rule :=
  ⟨"违反本条例规定，在优化营商环境工作中有失职、渎职或者损害营商环境行为，依法应当承担法律责任的，", "有关法律、法规规定", "予以处理", .direct⟩
theorem rule_f5a18c8da102_78 (e : Evidence) :
    documented check_f5a18c8da102_78 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5a18c8da102_78.matter = .yes ∧
      e.identified check_f5a18c8da102_78.basis = .yes ∧ e.fits check_f5a18c8da102_78.matter check_f5a18c8da102_78.basis = .yes ∧
      condition check_f5a18c8da102_78.mode e = true ∧ e.performed check_f5a18c8da102_78.basis check_f5a18c8da102_78.action = .yes :=
  documented_iff check_f5a18c8da102_78 e
example : tests check_f5a18c8da102_78 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十五条（节选）　对申诉、控告、检举类信访事项，有权处理的国家机关应当按照有关法律、法规规定的程序处理。
转引依据与办理记录
-/
def check_1c2cf33144fc_45 : Rule :=
  ⟨"对申诉、控告、检举类信访事项，有权处理的国家机关应当", "有关法律、法规规定的程序", "处理", .direct⟩
theorem rule_1c2cf33144fc_45 (e : Evidence) :
    documented check_1c2cf33144fc_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_1c2cf33144fc_45.matter = .yes ∧
      e.identified check_1c2cf33144fc_45.basis = .yes ∧ e.fits check_1c2cf33144fc_45.matter check_1c2cf33144fc_45.basis = .yes ∧
      condition check_1c2cf33144fc_45.mode e = true ∧ e.performed check_1c2cf33144fc_45.basis check_1c2cf33144fc_45.action = .yes :=
  documented_iff check_1c2cf33144fc_45 e
example : tests check_1c2cf33144fc_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第七条（节选）　市司法鉴定协会在市司法行政部门的指导、监督下，依照协会章程开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒。
转引依据与办理记录
-/
def check_7ec003e486ca_7 : Rule :=
  ⟨"市司法鉴定协会在市司法行政部门的指导、监督下，", "协会章程", "开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒", .direct⟩
theorem rule_7ec003e486ca_7 (e : Evidence) :
    documented check_7ec003e486ca_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ec003e486ca_7.matter = .yes ∧
      e.identified check_7ec003e486ca_7.basis = .yes ∧ e.fits check_7ec003e486ca_7.matter check_7ec003e486ca_7.basis = .yes ∧
      condition check_7ec003e486ca_7.mode e = true ∧ e.performed check_7ec003e486ca_7.basis check_7ec003e486ca_7.action = .yes :=
  documented_iff check_7ec003e486ca_7 e
example : tests check_7ec003e486ca_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十七条（节选）　人大常委会按照有备必审的要求完善审查工作机制，细化审查基准，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_db50c4654fe3_17 : Rule :=
  ⟨"人大常委会", "有备必审的要求", "完善审查工作机制，细化审查基准，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_db50c4654fe3_17 (e : Evidence) :
    documented check_db50c4654fe3_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_db50c4654fe3_17.matter = .yes ∧
      e.identified check_db50c4654fe3_17.basis = .yes ∧ e.fits check_db50c4654fe3_17.matter check_db50c4654fe3_17.basis = .yes ∧
      condition check_db50c4654fe3_17.mode e = true ∧ e.performed check_db50c4654fe3_17.basis check_db50c4654fe3_17.action = .yes :=
  documented_iff check_db50c4654fe3_17 e
example : tests check_db50c4654fe3_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十九条（节选）　市人民政府及其有关部门应根据本办法制定相应的配套政策。
转引依据与办理记录
-/
def check_9c2f813d52fd_29 : Rule :=
  ⟨"市人民政府及其有关部门应", "本办法", "制定相应的配套政策", .direct⟩
theorem rule_9c2f813d52fd_29 (e : Evidence) :
    documented check_9c2f813d52fd_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_9c2f813d52fd_29.matter = .yes ∧
      e.identified check_9c2f813d52fd_29.basis = .yes ∧ e.fits check_9c2f813d52fd_29.matter check_9c2f813d52fd_29.basis = .yes ∧
      condition check_9c2f813d52fd_29.mode e = true ∧ e.performed check_9c2f813d52fd_29.basis check_9c2f813d52fd_29.action = .yes :=
  documented_iff check_9c2f813d52fd_29 e
example : tests check_9c2f813d52fd_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十六条（节选）　非国有文物保护单位的所有者或使用者，应按照文物行政部门制定的文物保护制度，履行文物保护职责，确保文物安全，接受市和区县（自治县）文物行政部门对文物保护的指导和监督。
转引依据与办理记录
-/
def check_03ddb6e88d9a_16 : Rule :=
  ⟨"非国有文物保护单位的所有者或使用者，应", "文物行政部门制定的文物保护制度", "履行文物保护职责，确保文物安全，接受市和区县（自治县）文物行政部门对文物保护的指导和监督", .direct⟩
theorem rule_03ddb6e88d9a_16 (e : Evidence) :
    documented check_03ddb6e88d9a_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_03ddb6e88d9a_16.matter = .yes ∧
      e.identified check_03ddb6e88d9a_16.basis = .yes ∧ e.fits check_03ddb6e88d9a_16.matter check_03ddb6e88d9a_16.basis = .yes ∧
      condition check_03ddb6e88d9a_16.mode e = true ∧ e.performed check_03ddb6e88d9a_16.basis check_03ddb6e88d9a_16.action = .yes :=
  documented_iff check_03ddb6e88d9a_16 e
example : tests check_03ddb6e88d9a_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十五条（节选）　市和区县（自治县）人民政府及有关部门对国家和本市认定的民族贸易、民族用品生产企业，以少数民族为主要服务对象饮食、副食、肉食经营单位和生产、加工企业，应按照有关规定给予税费、信贷、财政等方面的扶持。
转引依据与办理记录
-/
def check_e64bb3ae9cd4_15 : Rule :=
  ⟨"市和区县（自治县）人民政府及有关部门对国家和本市认定的民族贸易、民族用品生产企业，以少数民族为主要服务对象饮食、副食、肉食经营单位和生产、加工企业，应", "有关规定", "给予税费、信贷、财政等方面的扶持", .direct⟩
theorem rule_e64bb3ae9cd4_15 (e : Evidence) :
    documented check_e64bb3ae9cd4_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_e64bb3ae9cd4_15.matter = .yes ∧
      e.identified check_e64bb3ae9cd4_15.basis = .yes ∧ e.fits check_e64bb3ae9cd4_15.matter check_e64bb3ae9cd4_15.basis = .yes ∧
      condition check_e64bb3ae9cd4_15.mode e = true ∧ e.performed check_e64bb3ae9cd4_15.basis check_e64bb3ae9cd4_15.action = .yes :=
  documented_iff check_e64bb3ae9cd4_15 e
example : tests check_e64bb3ae9cd4_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十一条（节选）　市和区县（自治县）科协办事机构实行独立建制，科协机关工作人员参照国家公务员制度进行管理。
参照依据与可比性记录
-/
def check_0f5af2aa51fa_11 : Rule :=
  ⟨"市和区县（自治县）科协办事机构实行独立建制，科协机关工作人员", "国家公务员制度", "进行管理", .reference⟩
theorem rule_0f5af2aa51fa_11 (e : Evidence) :
    documented check_0f5af2aa51fa_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_0f5af2aa51fa_11.matter = .yes ∧
      e.identified check_0f5af2aa51fa_11.basis = .yes ∧ e.fits check_0f5af2aa51fa_11.matter check_0f5af2aa51fa_11.basis = .yes ∧
      condition check_0f5af2aa51fa_11.mode e = true ∧ e.performed check_0f5af2aa51fa_11.basis check_0f5af2aa51fa_11.action = .yes :=
  documented_iff check_0f5af2aa51fa_11 e
example : tests check_0f5af2aa51fa_11 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十五条（节选）　以地方性法规、法规性决定或市人民政府规章设定行政事业性收费的，在提请市人民代表大会及其常务委员会或市人民政府审议前，有关主管部门或区县（自治县）人民政府应按本条例第十条、第十一条的规定向市财政部门和市价格主管部门提出专项书面申请，由市财政部门和市价格主管部门按照本条例第十二条、第十三条的规定分别对收费项目和收费标准提出审核意见。
转引依据与办理记录
-/
def check_c7cd60342733_15 : Rule :=
  ⟨"以地方性法规、法规性决定或市人民政府规章设定行政事业性收费的，在提请市人民代表大会及其常务委员会或市人民政府审议前，有关主管部门或区县（自治县）人民政府应按本条例第十条、第十一条的规定向市财政部门和市价格主管部门提出专项书面申请，由市财政部门和市价格主管部门", "本条例第十二条、第十三条的规定", "分别对收费项目和收费标准提出审核意见", .direct⟩
theorem rule_c7cd60342733_15 (e : Evidence) :
    documented check_c7cd60342733_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_c7cd60342733_15.matter = .yes ∧
      e.identified check_c7cd60342733_15.basis = .yes ∧ e.fits check_c7cd60342733_15.matter check_c7cd60342733_15.basis = .yes ∧
      condition check_c7cd60342733_15.mode e = true ∧ e.performed check_c7cd60342733_15.basis check_c7cd60342733_15.action = .yes :=
  documented_iff check_c7cd60342733_15 e
example : tests check_c7cd60342733_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四十三条（节选）　具有本市户籍的人员在本市行政区域外被认定为见义勇为人员的，经该人员户籍所在地区县（自治县）人民政府确认后，参照本条例有关规定享受相关优待和保护。
参照依据与可比性记录
-/
def check_96d0ed89e8f3_43 : Rule :=
  ⟨"具有本市户籍的人员在本市行政区域外被认定为见义勇为人员的，经该人员户籍所在地区县（自治县）人民政府确认后，", "本条例有关规定", "享受相关优待和保护", .reference⟩
theorem rule_96d0ed89e8f3_43 (e : Evidence) :
    documented check_96d0ed89e8f3_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_96d0ed89e8f3_43.matter = .yes ∧
      e.identified check_96d0ed89e8f3_43.basis = .yes ∧ e.fits check_96d0ed89e8f3_43.matter check_96d0ed89e8f3_43.basis = .yes ∧
      condition check_96d0ed89e8f3_43.mode e = true ∧ e.performed check_96d0ed89e8f3_43.basis check_96d0ed89e8f3_43.action = .yes :=
  documented_iff check_96d0ed89e8f3_43 e
example : tests check_96d0ed89e8f3_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六十八条（节选）　市人民政府确定纳入轨道交通一体化运营管理的市域（郊）铁路，参照本条例有关运营安全与服务的规定执行。
参照依据与可比性记录
-/
def check_ffbbccced29c_68 : Rule :=
  ⟨"市人民政府确定纳入轨道交通一体化运营管理的市域（郊）铁路，", "本条例有关运营安全与服务的规定", "执行", .reference⟩
theorem rule_ffbbccced29c_68 (e : Evidence) :
    documented check_ffbbccced29c_68 e = true ↔ e.sameVersion = true ∧ e.inScope check_ffbbccced29c_68.matter = .yes ∧
      e.identified check_ffbbccced29c_68.basis = .yes ∧ e.fits check_ffbbccced29c_68.matter check_ffbbccced29c_68.basis = .yes ∧
      condition check_ffbbccced29c_68.mode e = true ∧ e.performed check_ffbbccced29c_68.basis check_ffbbccced29c_68.action = .yes :=
  documented_iff check_ffbbccced29c_68 e
example : tests check_ffbbccced29c_68 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十六条（节选）　采用承包、租赁、拍卖等方式在宜林荒山造林的，应签定合同，并按照区县（自治县）人民政府确定的期限完成造林任务。
转引依据与办理记录
-/
def check_57f5748c07d4_16 : Rule :=
  ⟨"采用承包、租赁、拍卖等方式在宜林荒山造林的，应签定合同，并", "区县（自治县）人民政府确定的期限", "完成造林任务", .direct⟩
theorem rule_57f5748c07d4_16 (e : Evidence) :
    documented check_57f5748c07d4_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_57f5748c07d4_16.matter = .yes ∧
      e.identified check_57f5748c07d4_16.basis = .yes ∧ e.fits check_57f5748c07d4_16.matter check_57f5748c07d4_16.basis = .yes ∧
      condition check_57f5748c07d4_16.mode e = true ∧ e.performed check_57f5748c07d4_16.basis check_57f5748c07d4_16.action = .yes :=
  documented_iff check_57f5748c07d4_16 e
example : tests check_57f5748c07d4_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十七条（节选）　工会工作人员在进行集体协商和订立、履行集体合同过程中，不履行职责，损害职工权益的，由本级工会或者上级工会责令改正，并视情节轻重，依照法律、法规和《中国工会章程》等有关规定处理。
转引依据与办理记录
-/
def check_eb6d09f35f2d_57 : Rule :=
  ⟨"工会工作人员在进行集体协商和订立、履行集体合同过程中，不履行职责，损害职工权益的，由本级工会或者上级工会责令改正，并视情节轻重，", "法律、法规和《中国工会章程》等有关规定", "处理", .direct⟩
theorem rule_eb6d09f35f2d_57 (e : Evidence) :
    documented check_eb6d09f35f2d_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb6d09f35f2d_57.matter = .yes ∧
      e.identified check_eb6d09f35f2d_57.basis = .yes ∧ e.fits check_eb6d09f35f2d_57.matter check_eb6d09f35f2d_57.basis = .yes ∧
      condition check_eb6d09f35f2d_57.mode e = true ∧ e.performed check_eb6d09f35f2d_57.basis check_eb6d09f35f2d_57.action = .yes :=
  documented_iff check_eb6d09f35f2d_57 e
example : tests check_eb6d09f35f2d_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
