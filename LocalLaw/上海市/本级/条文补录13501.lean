import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十九条（节选）　区和乡、镇人民代表大会代表建议、批评和意见的提出和处理参照本规定执行。
参照依据与可比性记录
-/
def check_51bcb0cf8e0a_29 : Rule :=
  ⟨"区和乡、镇人民代表大会代表建议、批评和意见的提出和处理", "本规定", "执行", .reference⟩
theorem rule_51bcb0cf8e0a_29 (e : Evidence) :
    documented check_51bcb0cf8e0a_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_51bcb0cf8e0a_29.matter = .yes ∧
      e.identified check_51bcb0cf8e0a_29.basis = .yes ∧ e.fits check_51bcb0cf8e0a_29.matter check_51bcb0cf8e0a_29.basis = .yes ∧
      condition check_51bcb0cf8e0a_29.mode e = true ∧ e.performed check_51bcb0cf8e0a_29.basis check_51bcb0cf8e0a_29.action = .yes :=
  documented_iff check_51bcb0cf8e0a_29 e
example : tests check_51bcb0cf8e0a_29 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二条（节选）　区和乡镇人民代表大会是本行政区域的地方国家权力机关，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，依照宪法和法律法规的规定行使职权。
转引依据与办理记录
-/
def check_e21a86e8a194_2 : Rule :=
  ⟨"区和乡镇人民代表大会是本行政区域的地方国家权力机关，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，", "宪法和法律法规的规定", "行使职权", .direct⟩
theorem rule_e21a86e8a194_2 (e : Evidence) :
    documented check_e21a86e8a194_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_e21a86e8a194_2.matter = .yes ∧
      e.identified check_e21a86e8a194_2.basis = .yes ∧ e.fits check_e21a86e8a194_2.matter check_e21a86e8a194_2.basis = .yes ∧
      condition check_e21a86e8a194_2.mode e = true ∧ e.performed check_e21a86e8a194_2.basis check_e21a86e8a194_2.action = .yes :=
  documented_iff check_e21a86e8a194_2 e
example : tests check_e21a86e8a194_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第十四条（节选）　市人大常委会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_5b5b877011dc_14 : Rule :=
  ⟨"市人大常委会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_5b5b877011dc_14 (e : Evidence) :
    documented check_5b5b877011dc_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b5b877011dc_14.matter = .yes ∧
      e.identified check_5b5b877011dc_14.basis = .yes ∧ e.fits check_5b5b877011dc_14.matter check_5b5b877011dc_14.basis = .yes ∧
      condition check_5b5b877011dc_14.mode e = true ∧ e.performed check_5b5b877011dc_14.basis check_5b5b877011dc_14.action = .yes :=
  documented_iff check_5b5b877011dc_14 e
example : tests check_5b5b877011dc_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第四十一条（节选）　本市各区人民代表大会常务委员会参照本条例对依法接受本级人大常委会监督的地方国家机关制定的有关规范性文件进行备案审查。
参照依据与可比性记录
-/
def check_5b5b877011dc_41 : Rule :=
  ⟨"本市各区人民代表大会常务委员会", "本条例", "对依法接受本级人大常委会监督的地方国家机关制定的有关规范性文件进行备案审查", .reference⟩
theorem rule_5b5b877011dc_41 (e : Evidence) :
    documented check_5b5b877011dc_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b5b877011dc_41.matter = .yes ∧
      e.identified check_5b5b877011dc_41.basis = .yes ∧ e.fits check_5b5b877011dc_41.matter check_5b5b877011dc_41.basis = .yes ∧
      condition check_5b5b877011dc_41.mode e = true ∧ e.performed check_5b5b877011dc_41.basis check_5b5b877011dc_41.action = .yes :=
  documented_iff check_5b5b877011dc_41 e
example : tests check_5b5b877011dc_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第二十一条（节选）　本市人民团体和承担社会公共管理职能的企事业单位的人民建议征集工作，参照本规定执行。
参照依据与可比性记录
-/
def check_0235666387e4_21 : Rule :=
  ⟨"本市人民团体和承担社会公共管理职能的企事业单位的人民建议征集工作，", "本规定", "执行", .reference⟩
theorem rule_0235666387e4_21 (e : Evidence) :
    documented check_0235666387e4_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_0235666387e4_21.matter = .yes ∧
      e.identified check_0235666387e4_21.basis = .yes ∧ e.fits check_0235666387e4_21.matter check_0235666387e4_21.basis = .yes ∧
      condition check_0235666387e4_21.mode e = true ∧ e.performed check_0235666387e4_21.basis check_0235666387e4_21.action = .yes :=
  documented_iff check_0235666387e4_21 e
example : tests check_0235666387e4_21 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十条（节选）　机动车停车场（库）的专项维修资金按照物业管理专项维修资金标准交纳，纳入业主大会的专项维修资金账户管理，单独核算。
转引依据与办理记录
-/
def check_8951bc663b8b_70 : Rule :=
  ⟨"机动车停车场（库）的专项维修资金", "物业管理专项维修资金标准", "交纳，纳入业主大会的专项维修资金账户管理，单独核算", .direct⟩
theorem rule_8951bc663b8b_70 (e : Evidence) :
    documented check_8951bc663b8b_70 e = true ↔ e.sameVersion = true ∧ e.inScope check_8951bc663b8b_70.matter = .yes ∧
      e.identified check_8951bc663b8b_70.basis = .yes ∧ e.fits check_8951bc663b8b_70.matter check_8951bc663b8b_70.basis = .yes ∧
      condition check_8951bc663b8b_70.mode e = true ∧ e.performed check_8951bc663b8b_70.basis check_8951bc663b8b_70.action = .yes :=
  documented_iff check_8951bc663b8b_70 e
example : tests check_8951bc663b8b_70 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第三十二条（节选）　本市接受无偿援助购置、建设或者捐赠的大型科学仪器设施的共享，参照本规定关于本市财政资金出资购置、建设的大型科学仪器设施共享的有关规定执行。
参照依据与可比性记录
-/
def check_3530722c2e52_32 : Rule :=
  ⟨"本市接受无偿援助购置、建设或者捐赠的大型科学仪器设施的共享，", "本规定关于本市财政资金出资购置、建设的大型科学仪器设施共享的有关规定", "执行", .reference⟩
theorem rule_3530722c2e52_32 (e : Evidence) :
    documented check_3530722c2e52_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_3530722c2e52_32.matter = .yes ∧
      e.identified check_3530722c2e52_32.basis = .yes ∧ e.fits check_3530722c2e52_32.matter check_3530722c2e52_32.basis = .yes ∧
      condition check_3530722c2e52_32.mode e = true ∧ e.performed check_3530722c2e52_32.basis check_3530722c2e52_32.action = .yes :=
  documented_iff check_3530722c2e52_32 e
example : tests check_3530722c2e52_32 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十七条（节选）　违反本条例规定的行为，按照《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》及其他有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_c502f98652d6_37 : Rule :=
  ⟨"违反本条例规定的行为，", "《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》及其他有关法律、法规的规定", "处理", .direct⟩
theorem rule_c502f98652d6_37 (e : Evidence) :
    documented check_c502f98652d6_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_c502f98652d6_37.matter = .yes ∧
      e.identified check_c502f98652d6_37.basis = .yes ∧ e.fits check_c502f98652d6_37.matter check_c502f98652d6_37.basis = .yes ∧
      condition check_c502f98652d6_37.mode e = true ∧ e.performed check_c502f98652d6_37.basis check_c502f98652d6_37.action = .yes :=
  documented_iff check_c502f98652d6_37 e
example : tests check_c502f98652d6_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四条（节选）　本市依照法律、行政法规，对不同类型、类别鉴定机构、鉴定人实行分类管理。
转引依据与办理记录
-/
def check_48d2c42b3aa9_4 : Rule :=
  ⟨"本市", "法律、行政法规", "对不同类型、类别鉴定机构、鉴定人实行分类管理", .direct⟩
theorem rule_48d2c42b3aa9_4 (e : Evidence) :
    documented check_48d2c42b3aa9_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_48d2c42b3aa9_4.matter = .yes ∧
      e.identified check_48d2c42b3aa9_4.basis = .yes ∧ e.fits check_48d2c42b3aa9_4.matter check_48d2c42b3aa9_4.basis = .yes ∧
      condition check_48d2c42b3aa9_4.mode e = true ∧ e.performed check_48d2c42b3aa9_4.basis check_48d2c42b3aa9_4.action = .yes :=
  documented_iff check_48d2c42b3aa9_4 e
example : tests check_48d2c42b3aa9_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十一条（节选）　前款规定以外的地名，可以根据实际需要和环境条件设置地名标志。
转引依据与办理记录
-/
def check_ca0bdcdcb82c_31 : Rule :=
  ⟨"前款规定以外的地名，可以", "实际需要和环境条件", "设置地名标志", .direct⟩
theorem rule_ca0bdcdcb82c_31 (e : Evidence) :
    documented check_ca0bdcdcb82c_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca0bdcdcb82c_31.matter = .yes ∧
      e.identified check_ca0bdcdcb82c_31.basis = .yes ∧ e.fits check_ca0bdcdcb82c_31.matter check_ca0bdcdcb82c_31.basis = .yes ∧
      condition check_ca0bdcdcb82c_31.mode e = true ∧ e.performed check_ca0bdcdcb82c_31.basis check_ca0bdcdcb82c_31.action = .yes :=
  documented_iff check_ca0bdcdcb82c_31 e
example : tests check_ca0bdcdcb82c_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十一条（节选）　建设工程施工可能损坏城市道路的，建设单位应当在施工前，与市市管处或者区、县市政工程管理部门签订城市道路保护协议，并按照保护协议的有关要求进行施工。
转引依据与办理记录
-/
def check_228b198d9dc6_31 : Rule :=
  ⟨"建设工程施工可能损坏城市道路的，建设单位应当在施工前，与市市管处或者区、县市政工程管理部门签订城市道路保护协议，并", "保护协议的有关要求", "进行施工", .direct⟩
theorem rule_228b198d9dc6_31 (e : Evidence) :
    documented check_228b198d9dc6_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_228b198d9dc6_31.matter = .yes ∧
      e.identified check_228b198d9dc6_31.basis = .yes ∧ e.fits check_228b198d9dc6_31.matter check_228b198d9dc6_31.basis = .yes ∧
      condition check_228b198d9dc6_31.mode e = true ∧ e.performed check_228b198d9dc6_31.basis check_228b198d9dc6_31.action = .yes :=
  documented_iff check_228b198d9dc6_31 e
example : tests check_228b198d9dc6_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第九条（节选）　归侨、侨眷有权依法申请成立其他社会团体，按照各自的章程进行适合归侨、侨眷需要的合法的社会活动。
转引依据与办理记录
-/
def check_ddbce27c6e02_9 : Rule :=
  ⟨"归侨、侨眷有权依法申请成立其他社会团体，", "各自的章程", "进行适合归侨、侨眷需要的合法的社会活动", .direct⟩
theorem rule_ddbce27c6e02_9 (e : Evidence) :
    documented check_ddbce27c6e02_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_ddbce27c6e02_9.matter = .yes ∧
      e.identified check_ddbce27c6e02_9.basis = .yes ∧ e.fits check_ddbce27c6e02_9.matter check_ddbce27c6e02_9.basis = .yes ∧
      condition check_ddbce27c6e02_9.mode e = true ∧ e.performed check_ddbce27c6e02_9.basis check_ddbce27c6e02_9.action = .yes :=
  documented_iff check_ddbce27c6e02_9 e
example : tests check_ddbce27c6e02_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二十三条（节选）　乡、村庄规划区的违法建筑拆除，由乡、镇人民政府参照本规定执行。
参照依据与可比性记录
-/
def check_074fa8033073_23 : Rule :=
  ⟨"乡、村庄规划区的违法建筑拆除，由乡、镇人民政府", "本规定", "执行", .reference⟩
theorem rule_074fa8033073_23 (e : Evidence) :
    documented check_074fa8033073_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_074fa8033073_23.matter = .yes ∧
      e.identified check_074fa8033073_23.basis = .yes ∧ e.fits check_074fa8033073_23.matter check_074fa8033073_23.basis = .yes ∧
      condition check_074fa8033073_23.mode e = true ∧ e.performed check_074fa8033073_23.basis check_074fa8033073_23.action = .yes :=
  documented_iff check_074fa8033073_23 e
example : tests check_074fa8033073_23 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十三条（节选）　对违反本条例规定的行为，按照国家和本市有关环境保护、固体废物污染环境防治、循环经济促进、清洁生产促进、反食品浪费、生活垃圾管理等法律、法规的规定处理。
转引依据与办理记录
-/
def check_041a6a6c507b_53 : Rule :=
  ⟨"对违反本条例规定的行为，", "国家和本市有关环境保护、固体废物污染环境防治、循环经济促进、清洁生产促进、反食品浪费、生活垃圾管理等法律、法规的规定", "处理", .direct⟩
theorem rule_041a6a6c507b_53 (e : Evidence) :
    documented check_041a6a6c507b_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_041a6a6c507b_53.matter = .yes ∧
      e.identified check_041a6a6c507b_53.basis = .yes ∧ e.fits check_041a6a6c507b_53.matter check_041a6a6c507b_53.basis = .yes ∧
      condition check_041a6a6c507b_53.mode e = true ∧ e.performed check_041a6a6c507b_53.basis check_041a6a6c507b_53.action = .yes :=
  documented_iff check_041a6a6c507b_53 e
example : tests check_041a6a6c507b_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十八条（节选）　有关行业协会商会依照法律、法规和章程，发挥协调和自律作用，代表行业和会员向有关部门反映民营经济组织及其经营者的意见建议与合理诉求，参与制定行业发展规划，提供信息咨询、宣传培训、市场拓展、交流合作、权益保护、纠纷处理等方面的服务。
转引依据与办理记录
-/
def check_c452535b2b0c_68 : Rule :=
  ⟨"有关行业协会商会", "法律、法规和章程", "发挥协调和自律作用，代表行业和会员向有关部门反映民营经济组织及其经营者的意见建议与合理诉求，参与制定行业发展规划，提供信息咨询、宣传培训、市场拓展、交流合作、权益保护、纠纷处理等方面的服务", .direct⟩
theorem rule_c452535b2b0c_68 (e : Evidence) :
    documented check_c452535b2b0c_68 e = true ↔ e.sameVersion = true ∧ e.inScope check_c452535b2b0c_68.matter = .yes ∧
      e.identified check_c452535b2b0c_68.basis = .yes ∧ e.fits check_c452535b2b0c_68.matter check_c452535b2b0c_68.basis = .yes ∧
      condition check_c452535b2b0c_68.mode e = true ∧ e.performed check_c452535b2b0c_68.basis check_c452535b2b0c_68.action = .yes :=
  documented_iff check_c452535b2b0c_68 e
example : tests check_c452535b2b0c_68 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十一条（节选）　本市按照统筹规划、合理布局、集约共享的要求，依法推进气象探测设施、气象信息专用传输设施、大型气象专用技术装备等气象设施建设，保护气象设施和气象探测环境。
转引依据与办理记录
-/
def check_3d1bc764b829_11 : Rule :=
  ⟨"本市", "统筹规划、合理布局、集约共享的要求", "依法推进气象探测设施、气象信息专用传输设施、大型气象专用技术装备等气象设施建设，保护气象设施和气象探测环境", .direct⟩
theorem rule_3d1bc764b829_11 (e : Evidence) :
    documented check_3d1bc764b829_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_3d1bc764b829_11.matter = .yes ∧
      e.identified check_3d1bc764b829_11.basis = .yes ∧ e.fits check_3d1bc764b829_11.matter check_3d1bc764b829_11.basis = .yes ∧
      condition check_3d1bc764b829_11.mode e = true ∧ e.performed check_3d1bc764b829_11.basis check_3d1bc764b829_11.action = .yes :=
  documented_iff check_3d1bc764b829_11 e
example : tests check_3d1bc764b829_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十二条（节选）　市气象主管机构按照安全可控、分类分级等要求，依托国家和本市规定的数据资源平台向社会开放公共气象数据。
转引依据与办理记录
-/
def check_3d1bc764b829_32 : Rule :=
  ⟨"市气象主管机构", "安全可控、分类分级等要求", "依托国家和本市规定的数据资源平台向社会开放公共气象数据", .direct⟩
theorem rule_3d1bc764b829_32 (e : Evidence) :
    documented check_3d1bc764b829_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_3d1bc764b829_32.matter = .yes ∧
      e.identified check_3d1bc764b829_32.basis = .yes ∧ e.fits check_3d1bc764b829_32.matter check_3d1bc764b829_32.basis = .yes ∧
      condition check_3d1bc764b829_32.mode e = true ∧ e.performed check_3d1bc764b829_32.basis check_3d1bc764b829_32.action = .yes :=
  documented_iff check_3d1bc764b829_32 e
example : tests check_3d1bc764b829_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十条（节选）　行政区域界线测绘，按照国务院和市人民政府规定的办法进行。
转引依据与办理记录
-/
def check_8babb139263a_10 : Rule :=
  ⟨"行政区域界线测绘，", "国务院和市人民政府规定的办法", "进行", .direct⟩
theorem rule_8babb139263a_10 (e : Evidence) :
    documented check_8babb139263a_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_8babb139263a_10.matter = .yes ∧
      e.identified check_8babb139263a_10.basis = .yes ∧ e.fits check_8babb139263a_10.matter check_8babb139263a_10.basis = .yes ∧
      condition check_8babb139263a_10.mode e = true ∧ e.performed check_8babb139263a_10.basis check_8babb139263a_10.action = .yes :=
  documented_iff check_8babb139263a_10 e
example : tests check_8babb139263a_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十七条（节选）　对违反本条例规定的行为，按照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_8d9c19d30985_27 : Rule :=
  ⟨"对违反本条例规定的行为，", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_8d9c19d30985_27 (e : Evidence) :
    documented check_8d9c19d30985_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d9c19d30985_27.matter = .yes ∧
      e.identified check_8d9c19d30985_27.basis = .yes ∧ e.fits check_8d9c19d30985_27.matter check_8d9c19d30985_27.basis = .yes ∧
      condition check_8d9c19d30985_27.mode e = true ∧ e.performed check_8d9c19d30985_27.basis check_8d9c19d30985_27.action = .yes :=
  documented_iff check_8d9c19d30985_27 e
example : tests check_8d9c19d30985_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十四条（节选）　违反本条例第三十三条规定，调整建成绿地内部布局减少原有的绿地面积的，由市或者区绿化管理部门按照前款规定处理。
转引依据与办理记录
-/
def check_56ed3d6c96c9_44 : Rule :=
  ⟨"违反本条例第三十三条规定，调整建成绿地内部布局减少原有的绿地面积的，由市或者区绿化管理部门", "前款规定", "处理", .direct⟩
theorem rule_56ed3d6c96c9_44 (e : Evidence) :
    documented check_56ed3d6c96c9_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_56ed3d6c96c9_44.matter = .yes ∧
      e.identified check_56ed3d6c96c9_44.basis = .yes ∧ e.fits check_56ed3d6c96c9_44.matter check_56ed3d6c96c9_44.basis = .yes ∧
      condition check_56ed3d6c96c9_44.mode e = true ∧ e.performed check_56ed3d6c96c9_44.basis check_56ed3d6c96c9_44.action = .yes :=
  documented_iff check_56ed3d6c96c9_44 e
example : tests check_56ed3d6c96c9_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十五条（节选）　航道建设用地和用海的取得，依照有关土地管理和海洋管理的法律、法规执行。
转引依据与办理记录
-/
def check_3b2b686147cd_15 : Rule :=
  ⟨"航道建设用地和用海的取得，", "有关土地管理和海洋管理的法律、法规", "执行", .direct⟩
theorem rule_3b2b686147cd_15 (e : Evidence) :
    documented check_3b2b686147cd_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b2b686147cd_15.matter = .yes ∧
      e.identified check_3b2b686147cd_15.basis = .yes ∧ e.fits check_3b2b686147cd_15.matter check_3b2b686147cd_15.basis = .yes ∧
      condition check_3b2b686147cd_15.mode e = true ∧ e.performed check_3b2b686147cd_15.basis check_3b2b686147cd_15.action = .yes :=
  documented_iff check_3b2b686147cd_15 e
example : tests check_3b2b686147cd_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十五条（节选）　违反本条例规定的行为，按照《音像制品管理条例》《出版管理条例》等法律、行政法规的规定处理。
转引依据与办理记录
-/
def check_1b77d9107148_35 : Rule :=
  ⟨"违反本条例规定的行为，", "《音像制品管理条例》《出版管理条例》等法律、行政法规的规定", "处理", .direct⟩
theorem rule_1b77d9107148_35 (e : Evidence) :
    documented check_1b77d9107148_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_1b77d9107148_35.matter = .yes ∧
      e.identified check_1b77d9107148_35.basis = .yes ∧ e.fits check_1b77d9107148_35.matter check_1b77d9107148_35.basis = .yes ∧
      condition check_1b77d9107148_35.mode e = true ∧ e.performed check_1b77d9107148_35.basis check_1b77d9107148_35.action = .yes :=
  documented_iff check_1b77d9107148_35 e
example : tests check_1b77d9107148_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
