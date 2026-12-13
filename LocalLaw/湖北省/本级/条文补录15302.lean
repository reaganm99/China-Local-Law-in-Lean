import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十四条（节选）　从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，应当具备国家规定的条件，具有与从事相关档案服务相适应的专业人员和专业服务能力，遵守有关安全保密规定，并接受档案主管部门的监督和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_068a878dedaa_24 : Rule :=
  ⟨"从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件，具有与从事相关档案服务相适应的专业人员和专业服务能力，遵守有关安全保密规定，并接受档案主管部门的监督和指导", .duty⟩
theorem rule_068a878dedaa_24 (e : Evidence) :
    review check_068a878dedaa_24 e = outcome check_068a878dedaa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_068a878dedaa_24.context = .yes ∧ e.party check_068a878dedaa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_068a878dedaa_24.action = .yes ∧ qualification check_068a878dedaa_24 e = .yes :=
  review_iff check_068a878dedaa_24 e
example : tests check_068a878dedaa_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十四条（节选）　对具有永久保存价值的档案，重要会议、重要工作、重大活动、重大突发事件和重大建设项目的档案，以及发生机构变动的单位档案，应当进行重点检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_068a878dedaa_44 : Rule :=
  ⟨"对具有永久保存价值的档案，重要会议、重要工作、重大活动、重大突发事件和重大建设项目的档案，以及发生机构变动的单位档案，", "本分句依上下文确定的适用主体", "", "进行重点检查", .duty⟩
theorem rule_068a878dedaa_44 (e : Evidence) :
    review check_068a878dedaa_44 e = outcome check_068a878dedaa_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_068a878dedaa_44.context = .yes ∧ e.party check_068a878dedaa_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_068a878dedaa_44.action = .yes ∧ qualification check_068a878dedaa_44 e = .yes :=
  review_iff check_068a878dedaa_44 e
example : tests check_068a878dedaa_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十六条（节选）　流入方应当依法保护依托森林资源生存的珍贵、濒危和有益的或者具有重要经济、科学研究价值的野生动物，原生地天然生长的珍贵植物和原生地生长并具有重要经济、科学研究、文化价值的濒危、稀有植物以及古树、名木。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2a8a2e390c8_16 : Rule :=
  ⟨"流入方", "本分句依上下文确定的适用主体", "依法", "保护依托森林资源生存的珍贵、濒危和有益的或者具有重要经济、科学研究价值的野生动物，原生地天然生长的珍贵植物和原生地生长并具有重要经济、科学研究、文化价值的濒危、稀有植物以及古树、名木", .duty⟩
theorem rule_e2a8a2e390c8_16 (e : Evidence) :
    review check_e2a8a2e390c8_16 e = outcome check_e2a8a2e390c8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2a8a2e390c8_16.context = .yes ∧ e.party check_e2a8a2e390c8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2a8a2e390c8_16.action = .yes ∧ qualification check_e2a8a2e390c8_16 e = .yes :=
  review_iff check_e2a8a2e390c8_16 e
example : tests check_e2a8a2e390c8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第八条（节选）　林区内相邻的行政区域或者单位，应当成立森林防火联防组织，定期组织联防检查，互通森林防火情况，积极协助预防和扑救森林火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92b41408f060_8 : Rule :=
  ⟨"林区内相邻的行政区域或者单位，", "本分句依上下文确定的适用主体", "", "成立森林防火联防组织，定期组织联防检查，互通森林防火情况，积极协助预防和扑救森林火灾", .duty⟩
theorem rule_92b41408f060_8 (e : Evidence) :
    review check_92b41408f060_8 e = outcome check_92b41408f060_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_92b41408f060_8.context = .yes ∧ e.party check_92b41408f060_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92b41408f060_8.action = .yes ∧ qualification check_92b41408f060_8 e = .yes :=
  review_iff check_92b41408f060_8 e
example : tests check_92b41408f060_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十四条（节选）　执行火灾扑救的防火车辆应当有专门的标志，按照国家和省的有关规定可免交通行（含过桥、过隧道）费、过渡费、停泊费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92b41408f060_14 : Rule :=
  ⟨"执行火灾扑救的防火车辆", "本分句依上下文确定的适用主体", "", "有专门的标志，按照国家和省的有关规定可免交通行（含过桥、过隧道）费、过渡费、停泊费", .duty⟩
theorem rule_92b41408f060_14 (e : Evidence) :
    review check_92b41408f060_14 e = outcome check_92b41408f060_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_92b41408f060_14.context = .yes ∧ e.party check_92b41408f060_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92b41408f060_14.action = .yes ∧ qualification check_92b41408f060_14 e = .yes :=
  review_iff check_92b41408f060_14 e
example : tests check_92b41408f060_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十六条（节选）　在民用机场净空保护区域内，民用机场所在地的各级人民政府应当控制、减少吸引鸟类动物的农作物或者植物的晾晒场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4fdb04e05a8_16 : Rule :=
  ⟨"在民用机场净空保护区域内", "民用机场所在地的各级人民政府", "", "控制、减少吸引鸟类动物的农作物或者植物的晾晒场", .duty⟩
theorem rule_d4fdb04e05a8_16 (e : Evidence) :
    review check_d4fdb04e05a8_16 e = outcome check_d4fdb04e05a8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4fdb04e05a8_16.context = .yes ∧ e.party check_d4fdb04e05a8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4fdb04e05a8_16.action = .yes ∧ qualification check_d4fdb04e05a8_16 e = .yes :=
  review_iff check_d4fdb04e05a8_16 e
example : tests check_d4fdb04e05a8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十一条（节选）　各级人民政府、有关部门和单位应当根据当地气象主管机构所属气象台（站）提供的降雨、降雪、大风等灾害性天气情况及预测，及时组织开展各种排水设施检查，加强对地质灾害易发区、洪涝易发区等地的巡查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d472559ef07_11 : Rule :=
  ⟨"各级人民政府、有关部门和单位", "各级人民政府、有关部门和单位", "", "根据当地气象主管机构所属气象台（站）提供的降雨、降雪、大风等灾害性天气情况及预测，及时组织开展各种排水设施检查，加强对地质灾害易发区、洪涝易发区等地的巡查", .duty⟩
theorem rule_8d472559ef07_11 (e : Evidence) :
    review check_8d472559ef07_11 e = outcome check_8d472559ef07_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d472559ef07_11.context = .yes ∧ e.party check_8d472559ef07_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d472559ef07_11.action = .yes ∧ qualification check_8d472559ef07_11 e = .yes :=
  review_iff check_8d472559ef07_11 e
example : tests check_8d472559ef07_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十三条（节选）　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，定期向生态环境主管部门提交地下水水质监测报告，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11584eabb1f8_33 : Rule :=
  ⟨"化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，", "本分句依上下文确定的适用主体", "", "采取防渗漏等措施，并建设地下水水质监测井进行监测，定期向生态环境主管部门提交地下水水质监测报告，防止地下水污染", .duty⟩
theorem rule_11584eabb1f8_33 (e : Evidence) :
    review check_11584eabb1f8_33 e = outcome check_11584eabb1f8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_11584eabb1f8_33.context = .yes ∧ e.party check_11584eabb1f8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11584eabb1f8_33.action = .yes ∧ qualification check_11584eabb1f8_33 e = .yes :=
  review_iff check_11584eabb1f8_33 e
example : tests check_11584eabb1f8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十七条（节选）　各级人民政府及其有关部门和可能发生水污染事故的企业事业单位，应当制定水污染事故的应急预案，并定期进行演练，做好应急准备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11584eabb1f8_57 : Rule :=
  ⟨"各级人民政府及其有关部门和可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "", "制定水污染事故的应急预案，并定期进行演练，做好应急准备", .duty⟩
theorem rule_11584eabb1f8_57 (e : Evidence) :
    review check_11584eabb1f8_57 e = outcome check_11584eabb1f8_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_11584eabb1f8_57.context = .yes ∧ e.party check_11584eabb1f8_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11584eabb1f8_57.action = .yes ∧ qualification check_11584eabb1f8_57 e = .yes :=
  review_iff check_11584eabb1f8_57 e
example : tests check_11584eabb1f8_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三十五条（节选）　建设危险货物码头，应当公开征求公众意见，并在可行性研究阶段按照国家规定进行安全评价，编制安全预评价报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e49b8e8a7f1_35 : Rule :=
  ⟨"建设危险货物码头，", "本分句依上下文确定的适用主体", "", "公开征求公众意见，并在可行性研究阶段按照国家规定进行安全评价，编制安全预评价报告", .duty⟩
theorem rule_9e49b8e8a7f1_35 (e : Evidence) :
    review check_9e49b8e8a7f1_35 e = outcome check_9e49b8e8a7f1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e49b8e8a7f1_35.context = .yes ∧ e.party check_9e49b8e8a7f1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e49b8e8a7f1_35.action = .yes ∧ qualification check_9e49b8e8a7f1_35 e = .yes :=
  review_iff check_9e49b8e8a7f1_35 e
example : tests check_9e49b8e8a7f1_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二十四条（节选）　汉江流域县级以上人民政府生态环境、卫生健康等主管部门应当加强对医疗机构废水和医疗废物收集、贮存、运输、处置等活动的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c678db679fa1_24 : Rule :=
  ⟨"汉江流域县级以上人民政府生态环境、卫生健康等主管部门", "汉江流域县级以上人民政府生态环境、卫生健康等主管部门", "", "加强对医疗机构废水和医疗废物收集、贮存、运输、处置等活动的监督检查", .duty⟩
theorem rule_c678db679fa1_24 (e : Evidence) :
    review check_c678db679fa1_24 e = outcome check_c678db679fa1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c678db679fa1_24.context = .yes ∧ e.party check_c678db679fa1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c678db679fa1_24.action = .yes ∧ qualification check_c678db679fa1_24 e = .yes :=
  review_iff check_c678db679fa1_24 e
example : tests check_c678db679fa1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二十七条（节选）　畜禽养殖场应当根据养殖规模、国家以及本省水污染防治要求，建设相应的雨污分流、粪污贮存、废弃物综合利用和无害化处理配套设施，实现达标排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c678db679fa1_27 : Rule :=
  ⟨"畜禽养殖场", "本分句依上下文确定的适用主体", "", "根据养殖规模、国家以及本省水污染防治要求，建设相应的雨污分流、粪污贮存、废弃物综合利用和无害化处理配套设施，实现达标排放", .duty⟩
theorem rule_c678db679fa1_27 (e : Evidence) :
    review check_c678db679fa1_27 e = outcome check_c678db679fa1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c678db679fa1_27.context = .yes ∧ e.party check_c678db679fa1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c678db679fa1_27.action = .yes ∧ qualification check_c678db679fa1_27 e = .yes :=
  review_iff check_c678db679fa1_27 e
example : tests check_c678db679fa1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十五条（节选）　采（运）砂船舶（机具）应当依法持有合格的检验证书、登记证书、必要的航行资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4eae8bf072a2_25 : Rule :=
  ⟨"采（运）砂船舶（机具）", "本分句依上下文确定的适用主体", "依法", "持有合格的检验证书、登记证书、必要的航行资料", .duty⟩
theorem rule_4eae8bf072a2_25 (e : Evidence) :
    review check_4eae8bf072a2_25 e = outcome check_4eae8bf072a2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eae8bf072a2_25.context = .yes ∧ e.party check_4eae8bf072a2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eae8bf072a2_25.action = .yes ∧ qualification check_4eae8bf072a2_25 e = .yes :=
  review_iff check_4eae8bf072a2_25 e
example : tests check_4eae8bf072a2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十一条（节选）　灵活就业的流动人口，可以按照有关规定参加基本养老保险、基本医疗保险等，并享受相关待遇。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_176346ce7c47_11 : Rule :=
  ⟨"灵活就业的流动人口，", "本分句依上下文确定的适用主体", "", "按照有关规定参加基本养老保险、基本医疗保险等，并享受相关待遇", .choice⟩
theorem rule_176346ce7c47_11 (e : Evidence) :
    review check_176346ce7c47_11 e = outcome check_176346ce7c47_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_176346ce7c47_11.context = .yes ∧ e.party check_176346ce7c47_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_176346ce7c47_11.action = .yes ∧ qualification check_176346ce7c47_11 e = .yes :=
  review_iff check_176346ce7c47_11 e
example : tests check_176346ce7c47_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十三条（节选）　流动人口应当自到达居住地七日内，持本人居民身份证或者其他有效身份证明向居住地公安派出所或者社区流动人口服务和管理站申报居住登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_176346ce7c47_43 : Rule :=
  ⟨"流动人口", "本分句依上下文确定的适用主体", "", "自到达居住地七日内，持本人居民身份证或者其他有效身份证明向居住地公安派出所或者社区流动人口服务和管理站申报居住登记", .duty⟩
theorem rule_176346ce7c47_43 (e : Evidence) :
    review check_176346ce7c47_43 e = outcome check_176346ce7c47_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_176346ce7c47_43.context = .yes ∧ e.party check_176346ce7c47_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_176346ce7c47_43.action = .yes ∧ qualification check_176346ce7c47_43 e = .yes :=
  review_iff check_176346ce7c47_43 e
example : tests check_176346ce7c47_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十五条（节选）　测绘成果的公开、利用和保密，应当按照国家、省有关规定执行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee0d4604dfa3_25 : Rule :=
  ⟨"测绘成果的公开、利用和保密，", "本分句依上下文确定的适用主体", "", "按照国家、省有关规定执行", .duty⟩
theorem rule_ee0d4604dfa3_25 (e : Evidence) :
    review check_ee0d4604dfa3_25 e = outcome check_ee0d4604dfa3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0d4604dfa3_25.context = .yes ∧ e.party check_ee0d4604dfa3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0d4604dfa3_25.action = .yes ∧ qualification check_ee0d4604dfa3_25 e = .yes :=
  review_iff check_ee0d4604dfa3_25 e
example : tests check_ee0d4604dfa3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十三条（节选）　家用汽车销售者应当向消费者随车交付发票、合格证、三包凭证等随车资料及符合规定的随车物品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95bd2cc527c3_33 : Rule :=
  ⟨"家用汽车销售者", "本分句依上下文确定的适用主体", "", "向消费者随车交付发票、合格证、三包凭证等随车资料及符合规定的随车物品", .duty⟩
theorem rule_95bd2cc527c3_33 (e : Evidence) :
    review check_95bd2cc527c3_33 e = outcome check_95bd2cc527c3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_95bd2cc527c3_33.context = .yes ∧ e.party check_95bd2cc527c3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95bd2cc527c3_33.action = .yes ∧ qualification check_95bd2cc527c3_33 e = .yes :=
  review_iff check_95bd2cc527c3_33 e
example : tests check_95bd2cc527c3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十一条（节选）　建筑物或者场所改变用途，依据国家工程建设消防技术标准需要进行消防设计的，建筑物或者场所的所有权人或者使用人应当按照本条例第二十条的规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0292a1a33743_21 : Rule :=
  ⟨"建筑物或者场所改变用途，依据国家工程建设消防技术标准需要进行消防设计的，建筑物或者场所的所有权人或者使用人", "本分句依上下文确定的适用主体", "", "按照本条例第二十条的规定执行", .duty⟩
theorem rule_0292a1a33743_21 (e : Evidence) :
    review check_0292a1a33743_21 e = outcome check_0292a1a33743_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_21.context = .yes ∧ e.party check_0292a1a33743_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_21.action = .yes ∧ qualification check_0292a1a33743_21 e = .yes :=
  review_iff check_0292a1a33743_21 e
example : tests check_0292a1a33743_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十一条（节选）　消防控制室应当二十四小时有操作人员值守，及时处理报警信号。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0292a1a33743_31 : Rule :=
  ⟨"消防控制室", "本分句依上下文确定的适用主体", "", "二十四小时有操作人员值守，及时处理报警信号", .duty⟩
theorem rule_0292a1a33743_31 (e : Evidence) :
    review check_0292a1a33743_31 e = outcome check_0292a1a33743_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_31.context = .yes ∧ e.party check_0292a1a33743_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_31.action = .yes ∧ qualification check_0292a1a33743_31 e = .yes :=
  review_iff check_0292a1a33743_31 e
example : tests check_0292a1a33743_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十四条（节选）　省和清江流域县级以上人民政府应当支持和推进绿色有机农业发展，引导建设示范基地，加大绿色有机农产品标准化种养技术和科技成果推广应用，支持创建绿色有机农产品品牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c29499afb362_24 : Rule :=
  ⟨"省和清江流域县级以上人民政府", "省和清江流域县级以上人民政府", "", "支持和推进绿色有机农业发展，引导建设示范基地，加大绿色有机农产品标准化种养技术和科技成果推广应用，支持创建绿色有机农产品品牌", .duty⟩
theorem rule_c29499afb362_24 (e : Evidence) :
    review check_c29499afb362_24 e = outcome check_c29499afb362_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29499afb362_24.context = .yes ∧ e.party check_c29499afb362_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29499afb362_24.action = .yes ∧ qualification check_c29499afb362_24 e = .yes :=
  review_iff check_c29499afb362_24 e
example : tests check_c29499afb362_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三十九条（节选）　县（市、区）、乡镇人民政府应当统筹安排建设湖泊流域内城乡垃圾收集、运输、处置设施，在村庄设置垃圾收集点，对垃圾分类收集，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6386d3bf255_39 : Rule :=
  ⟨"县（市、区）、乡镇人民政府", "县（市、区）、乡镇人民政府", "", "统筹安排建设湖泊流域内城乡垃圾收集、运输、处置设施，在村庄设置垃圾收集点，对垃圾分类收集，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平", .duty⟩
theorem rule_a6386d3bf255_39 (e : Evidence) :
    review check_a6386d3bf255_39 e = outcome check_a6386d3bf255_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6386d3bf255_39.context = .yes ∧ e.party check_a6386d3bf255_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6386d3bf255_39.action = .yes ∧ qualification check_a6386d3bf255_39 e = .yes :=
  review_iff check_a6386d3bf255_39 e
example : tests check_a6386d3bf255_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第四十七条（节选）　县级以上人民政府应当组织农业农村等有关主管部门在科学论证的基础上，采取适量投放水生物、放养滤食性鱼类、底栖生物移植等措施修复水域生态系统，并对各类水生植物的残体以及有害水生植物进行清除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6386d3bf255_47 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织农业农村等有关主管部门在科学论证的基础上，采取适量投放水生物、放养滤食性鱼类、底栖生物移植等措施修复水域生态系统，并对各类水生植物的残体以及有害水生植物进行清除", .duty⟩
theorem rule_a6386d3bf255_47 (e : Evidence) :
    review check_a6386d3bf255_47 e = outcome check_a6386d3bf255_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6386d3bf255_47.context = .yes ∧ e.party check_a6386d3bf255_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6386d3bf255_47.action = .yes ∧ qualification check_a6386d3bf255_47 e = .yes :=
  review_iff check_a6386d3bf255_47 e
example : tests check_a6386d3bf255_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第二十九条（节选）　燃气用户应当遵守安全用气规则，使用合格的燃气燃烧器具和燃气气瓶，及时更换国家明令淘汰或者使用年限已届满的燃气燃烧器具、专用连接管等，并按照合同约定期限支付燃气费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b1bd60fbc4c_29 : Rule :=
  ⟨"燃气用户", "本分句依上下文确定的适用主体", "", "遵守安全用气规则，使用合格的燃气燃烧器具和燃气气瓶，及时更换国家明令淘汰或者使用年限已届满的燃气燃烧器具、专用连接管等，并按照合同约定期限支付燃气费用", .duty⟩
theorem rule_1b1bd60fbc4c_29 (e : Evidence) :
    review check_1b1bd60fbc4c_29 e = outcome check_1b1bd60fbc4c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b1bd60fbc4c_29.context = .yes ∧ e.party check_1b1bd60fbc4c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b1bd60fbc4c_29.action = .yes ∧ qualification check_1b1bd60fbc4c_29 e = .yes :=
  review_iff check_1b1bd60fbc4c_29 e
example : tests check_1b1bd60fbc4c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十二条（节选）　业主将住宅改变为经营性用房的，除遵守法律、法规和业主公约或者管理规约外，影响相邻人合法权益的，应当经有利害关系的业主同意，并依法办理有关手续，同时告知业主委员会和物业服务企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_298c3d502484_52 : Rule :=
  ⟨"业主将住宅改变为经营性用房的，除遵守法律、法规和业主公约或者管理规约外，影响相邻人合法权益的，", "本分句依上下文确定的适用主体", "", "经有利害关系的业主同意，并依法办理有关手续，同时告知业主委员会和物业服务企业", .duty⟩
theorem rule_298c3d502484_52 (e : Evidence) :
    review check_298c3d502484_52 e = outcome check_298c3d502484_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_298c3d502484_52.context = .yes ∧ e.party check_298c3d502484_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298c3d502484_52.action = .yes ∧ qualification check_298c3d502484_52 e = .yes :=
  review_iff check_298c3d502484_52 e
example : tests check_298c3d502484_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十九条（节选）　城乡规划、建设、公安、生态环境、城市管理、市场监督管理等行政主管部门，应当加强物业区域内公共秩序、治安消防、环境卫生、房屋使用、物业收费等方面的监督管理，建立违法行为投诉、处理和回复制度，并在物业区域内显著位置公布联系方式，依法及时处理物业区域内的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_298c3d502484_59 : Rule :=
  ⟨"城乡规划、建设、公安、生态环境、城市管理、市场监督管理等行政主管部门，", "本分句依上下文确定的适用主体", "", "加强物业区域内公共秩序、治安消防、环境卫生、房屋使用、物业收费等方面的监督管理，建立违法行为投诉、处理和回复制度，并在物业区域内显著位置公布联系方式，依法及时处理物业区域内的违法行为", .duty⟩
theorem rule_298c3d502484_59 (e : Evidence) :
    review check_298c3d502484_59 e = outcome check_298c3d502484_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_298c3d502484_59.context = .yes ∧ e.party check_298c3d502484_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298c3d502484_59.action = .yes ∧ qualification check_298c3d502484_59 e = .yes :=
  review_iff check_298c3d502484_59 e
example : tests check_298c3d502484_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第二十七条（节选）　电梯检验检测机构及其从业人员应当依法取得相应资质、资格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12ea15f0c5c4_27 : Rule :=
  ⟨"电梯检验检测机构及其从业人员", "电梯检验检测机构及其从业人员", "依法", "取得相应资质、资格", .duty⟩
theorem rule_12ea15f0c5c4_27 (e : Evidence) :
    review check_12ea15f0c5c4_27 e = outcome check_12ea15f0c5c4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ea15f0c5c4_27.context = .yes ∧ e.party check_12ea15f0c5c4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ea15f0c5c4_27.action = .yes ∧ qualification check_12ea15f0c5c4_27 e = .yes :=
  review_iff check_12ea15f0c5c4_27 e
example : tests check_12ea15f0c5c4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第六条（节选）　畜牧业生产经营者可以依法自愿成立行业协会、合作社。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84aaa05e14de_6 : Rule :=
  ⟨"畜牧业生产经营者", "畜牧业生产经营者", "依法", "自愿成立行业协会、合作社", .choice⟩
theorem rule_84aaa05e14de_6 (e : Evidence) :
    review check_84aaa05e14de_6 e = outcome check_84aaa05e14de_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_84aaa05e14de_6.context = .yes ∧ e.party check_84aaa05e14de_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84aaa05e14de_6.action = .yes ∧ qualification check_84aaa05e14de_6 e = .yes :=
  review_iff check_84aaa05e14de_6 e
example : tests check_84aaa05e14de_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十八条（节选）　达到畜禽养殖规模备案标准的畜禽养殖场，应当依法建立养殖档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84aaa05e14de_18 : Rule :=
  ⟨"达到畜禽养殖规模备案标准的畜禽养殖场，", "本分句依上下文确定的适用主体", "依法", "建立养殖档案", .duty⟩
theorem rule_84aaa05e14de_18 (e : Evidence) :
    review check_84aaa05e14de_18 e = outcome check_84aaa05e14de_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_84aaa05e14de_18.context = .yes ∧ e.party check_84aaa05e14de_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84aaa05e14de_18.action = .yes ∧ qualification check_84aaa05e14de_18 e = .yes :=
  review_iff check_84aaa05e14de_18 e
example : tests check_84aaa05e14de_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十条（节选）　畜禽养殖者应当严格按照国家规定，科学、合理使用兽药、饲料和饲料添加剂。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84aaa05e14de_20 : Rule :=
  ⟨"畜禽养殖者", "本分句依上下文确定的适用主体", "", "严格按照国家规定，科学、合理使用兽药、饲料和饲料添加剂", .duty⟩
theorem rule_84aaa05e14de_20 (e : Evidence) :
    review check_84aaa05e14de_20 e = outcome check_84aaa05e14de_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_84aaa05e14de_20.context = .yes ∧ e.party check_84aaa05e14de_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84aaa05e14de_20.action = .yes ∧ qualification check_84aaa05e14de_20 e = .yes :=
  review_iff check_84aaa05e14de_20 e
example : tests check_84aaa05e14de_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十六条（节选）　省信用信息中心应当对收到的社会信用信息在三日内完成比对、录入工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b9207781be9_16 : Rule :=
  ⟨"省信用信息中心", "本分句依上下文确定的适用主体", "", "对收到的社会信用信息在三日内完成比对、录入工作", .duty⟩
theorem rule_6b9207781be9_16 (e : Evidence) :
    review check_6b9207781be9_16 e = outcome check_6b9207781be9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b9207781be9_16.context = .yes ∧ e.party check_6b9207781be9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b9207781be9_16.action = .yes ∧ qualification check_6b9207781be9_16 e = .yes :=
  review_iff check_6b9207781be9_16 e
example : tests check_6b9207781be9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十四条（节选）　审定通过的主要农作物品种和林木良种，由省农作物品种或者林木品种审定委员会编号、颁发证书，由省人民政府农业农村、林业主管部门分别予以公告，可以在本行政区域内适宜的生态区域推广。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_359a14a5b043_24 : Rule :=
  ⟨"审定通过的主要农作物品种和林木良种，由省农作物品种或者林木品种审定委员会编号、颁发证书，由省人民政府农业农村、林业主管部门分别予以公告，", "本分句依上下文确定的适用主体", "", "在本行政区域内适宜的生态区域推广", .choice⟩
theorem rule_359a14a5b043_24 (e : Evidence) :
    review check_359a14a5b043_24 e = outcome check_359a14a5b043_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_359a14a5b043_24.context = .yes ∧ e.party check_359a14a5b043_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_359a14a5b043_24.action = .yes ∧ qualification check_359a14a5b043_24 e = .yes :=
  review_iff check_359a14a5b043_24 e
example : tests check_359a14a5b043_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十五条（节选）　销售的种子应当符合国家或者行业标准，附有标签和使用说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_359a14a5b043_35 : Rule :=
  ⟨"销售的种子", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准，附有标签和使用说明", .duty⟩
theorem rule_359a14a5b043_35 (e : Evidence) :
    review check_359a14a5b043_35 e = outcome check_359a14a5b043_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_359a14a5b043_35.context = .yes ∧ e.party check_359a14a5b043_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_359a14a5b043_35.action = .yes ∧ qualification check_359a14a5b043_35 e = .yes :=
  review_iff check_359a14a5b043_35 e
example : tests check_359a14a5b043_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十一条（节选）　县级以上人民政府农业农村、林业主管部门应当会同有关部门定期开展种子质量监测，建立完善质量追溯体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_359a14a5b043_41 : Rule :=
  ⟨"县级以上人民政府农业农村、林业主管部门", "县级以上人民政府农业农村、林业主管部门", "", "会同有关部门定期开展种子质量监测，建立完善质量追溯体系", .duty⟩
theorem rule_359a14a5b043_41 (e : Evidence) :
    review check_359a14a5b043_41 e = outcome check_359a14a5b043_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_359a14a5b043_41.context = .yes ∧ e.party check_359a14a5b043_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_359a14a5b043_41.action = .yes ∧ qualification check_359a14a5b043_41 e = .yes :=
  review_iff check_359a14a5b043_41 e
example : tests check_359a14a5b043_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第九条（节选）　科研机构、高等学校应当把科普工作纳入其工作计划，组织和支持科技人员、教师开展科普活动，鼓励其结合本职工作进行科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4ddbfb06af1_9 : Rule :=
  ⟨"科研机构、高等学校", "科研机构、高等学校", "", "把科普工作纳入其工作计划，组织和支持科技人员、教师开展科普活动，鼓励其结合本职工作进行科普宣传", .duty⟩
theorem rule_b4ddbfb06af1_9 (e : Evidence) :
    review check_b4ddbfb06af1_9 e = outcome check_b4ddbfb06af1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4ddbfb06af1_9.context = .yes ∧ e.party check_b4ddbfb06af1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4ddbfb06af1_9.action = .yes ∧ qualification check_b4ddbfb06af1_9 e = .yes :=
  review_iff check_b4ddbfb06af1_9 e
example : tests check_b4ddbfb06af1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十四条（节选）　县级以上人民政府教育、公安、市场监督管理、网信、金融管理等部门以及司法机关，应当开展保护老年人合法权益和防范诈骗、传销、非法集资等的普法宣传，增强老年人权益保护意识；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8543bf344ec_34 : Rule :=
  ⟨"县级以上人民政府教育、公安、市场监督管理、网信、金融管理等部门以及司法机关，", "本分句依上下文确定的适用主体", "", "开展保护老年人合法权益和防范诈骗、传销、非法集资等的普法宣传，增强老年人权益保护意识", .duty⟩
theorem rule_f8543bf344ec_34 (e : Evidence) :
    review check_f8543bf344ec_34 e = outcome check_f8543bf344ec_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8543bf344ec_34.context = .yes ∧ e.party check_f8543bf344ec_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8543bf344ec_34.action = .yes ∧ qualification check_f8543bf344ec_34 e = .yes :=
  review_iff check_f8543bf344ec_34 e
example : tests check_f8543bf344ec_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十四条（节选）　县级以上人民政府退役军人工作主管部门发现无名烈士墓或者英雄烈士亲属信息不明的烈士墓，应当会同党史、档案、公安、文物、规划等部门，通过梳理遗物、查阅档案、实地走访以及技术鉴定比对等方法为英雄烈士确认身份、寻找亲属。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebb28f10c8a3_14 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门发现无名烈士墓或者英雄烈士亲属信息不明的烈士墓，", "本分句依上下文确定的适用主体", "", "会同党史、档案、公安、文物、规划等部门，通过梳理遗物、查阅档案、实地走访以及技术鉴定比对等方法为英雄烈士确认身份、寻找亲属", .duty⟩
theorem rule_ebb28f10c8a3_14 (e : Evidence) :
    review check_ebb28f10c8a3_14 e = outcome check_ebb28f10c8a3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb28f10c8a3_14.context = .yes ∧ e.party check_ebb28f10c8a3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb28f10c8a3_14.action = .yes ∧ qualification check_ebb28f10c8a3_14 e = .yes :=
  review_iff check_ebb28f10c8a3_14 e
example : tests check_ebb28f10c8a3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二条（节选）　药品管理应当以人民健康为中心，坚持风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_2 : Rule :=
  ⟨"药品管理", "药品管理", "", "以人民健康为中心，坚持风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及", .duty⟩
theorem rule_85d358200c7f_2 (e : Evidence) :
    review check_85d358200c7f_2 e = outcome check_85d358200c7f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_2.context = .yes ∧ e.party check_85d358200c7f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_2.action = .yes ∧ qualification check_85d358200c7f_2 e = .yes :=
  review_iff check_85d358200c7f_2 e
example : tests check_85d358200c7f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三条（节选）　在本省行政区域内从事药品的研究、生产、经营、使用和监督管理的单位或者个人，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_3 : Rule :=
  ⟨"在本省行政区域内从事药品的研究、生产、经营、使用和监督管理的单位或者个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_85d358200c7f_3 (e : Evidence) :
    review check_85d358200c7f_3 e = outcome check_85d358200c7f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_3.context = .yes ∧ e.party check_85d358200c7f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_3.action = .yes ∧ qualification check_85d358200c7f_3 e = .yes :=
  review_iff check_85d358200c7f_3 e
example : tests check_85d358200c7f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第七条（节选）　任何组织和个人有权举报在药品研究、生产、经营、使用和监督管理中的违法行为，对药品监督管理工作提出意见和建议。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_7 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "举报在药品研究、生产、经营、使用和监督管理中的违法行为，对药品监督管理工作提出意见和建议", .right⟩
theorem rule_85d358200c7f_7 (e : Evidence) :
    review check_85d358200c7f_7 e = outcome check_85d358200c7f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_7.context = .yes ∧ e.party check_85d358200c7f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_7.action = .yes ∧ qualification check_85d358200c7f_7 e = .yes :=
  review_iff check_85d358200c7f_7 e
example : tests check_85d358200c7f_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第九条（节选）　药品研究的原始记录和申请药品注册的资料应当真实、完整和规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_9 : Rule :=
  ⟨"药品研究的原始记录和申请药品注册的资料", "药品研究的原始记录和申请药品注册的资料", "", "真实、完整和规范", .duty⟩
theorem rule_85d358200c7f_9 (e : Evidence) :
    review check_85d358200c7f_9 e = outcome check_85d358200c7f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_9.context = .yes ∧ e.party check_85d358200c7f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_9.action = .yes ∧ qualification check_85d358200c7f_9 e = .yes :=
  review_iff check_85d358200c7f_9 e
example : tests check_85d358200c7f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十六条（节选）　县级以上人民政府及药品监督管理部门，应当完善相关政策和措施，规范药品流通和药品采购，发展药品现代物流和连锁经营，促进药品生产、经营企业的整合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_16 : Rule :=
  ⟨"县级以上人民政府及药品监督管理部门，", "本分句依上下文确定的适用主体", "", "完善相关政策和措施，规范药品流通和药品采购，发展药品现代物流和连锁经营，促进药品生产、经营企业的整合", .duty⟩
theorem rule_85d358200c7f_16 (e : Evidence) :
    review check_85d358200c7f_16 e = outcome check_85d358200c7f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_16.context = .yes ∧ e.party check_85d358200c7f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_16.action = .yes ∧ qualification check_85d358200c7f_16 e = .yes :=
  review_iff check_85d358200c7f_16 e
example : tests check_85d358200c7f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十五条（节选）　药品价格主管部门核定药品价格，应当采取专家论证、评审、调查等方式了解情况，听取各方面的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_35 : Rule :=
  ⟨"药品价格主管部门核定药品价格，", "本分句依上下文确定的适用主体", "", "采取专家论证、评审、调查等方式了解情况，听取各方面的意见", .duty⟩
theorem rule_85d358200c7f_35 (e : Evidence) :
    review check_85d358200c7f_35 e = outcome check_85d358200c7f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_35.context = .yes ∧ e.party check_85d358200c7f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_35.action = .yes ∧ qualification check_85d358200c7f_35 e = .yes :=
  review_iff check_85d358200c7f_35 e
example : tests check_85d358200c7f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十条（节选）　药品上市许可持有人、药品生产、经营企业和使用单位应当依法从药品上市许可持有人或者具有药品生产、经营资格的企业购进药品；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85d358200c7f_40 : Rule :=
  ⟨"药品上市许可持有人、药品生产、经营企业和使用单位", "药品上市许可持有人、药品生产、经营企业和使用单位", "依法", "从药品上市许可持有人或者具有药品生产、经营资格的企业购进药品", .duty⟩
theorem rule_85d358200c7f_40 (e : Evidence) :
    review check_85d358200c7f_40 e = outcome check_85d358200c7f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_40.context = .yes ∧ e.party check_85d358200c7f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_40.action = .yes ∧ qualification check_85d358200c7f_40 e = .yes :=
  review_iff check_85d358200c7f_40 e
example : tests check_85d358200c7f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十一条（节选）　达到血吸虫病传播控制和传播阻断标准的地区，必须定期开展监测工作，巩固防治成果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a961b5359b9_21 : Rule :=
  ⟨"达到血吸虫病传播控制和传播阻断标准的地区，", "本分句依上下文确定的适用主体", "定期", "开展监测工作，巩固防治成果", .duty⟩
theorem rule_3a961b5359b9_21 (e : Evidence) :
    review check_3a961b5359b9_21 e = outcome check_3a961b5359b9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a961b5359b9_21.context = .yes ∧ e.party check_3a961b5359b9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a961b5359b9_21.action = .yes ∧ qualification check_3a961b5359b9_21 e = .yes :=
  review_iff check_3a961b5359b9_21 e
example : tests check_3a961b5359b9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十五条（节选）　已参加城镇基本医疗保险或者新型农村合作医疗的血吸虫病病人，其治疗血吸虫病的费用应当纳入城镇基本医疗保险或者新型农村合作医疗支付范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a961b5359b9_25 : Rule :=
  ⟨"已参加城镇基本医疗保险或者新型农村合作医疗的血吸虫病病人", "其治疗血吸虫病的费用", "", "纳入城镇基本医疗保险或者新型农村合作医疗支付范围", .duty⟩
theorem rule_3a961b5359b9_25 (e : Evidence) :
    review check_3a961b5359b9_25 e = outcome check_3a961b5359b9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a961b5359b9_25.context = .yes ∧ e.party check_3a961b5359b9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a961b5359b9_25.action = .yes ∧ qualification check_3a961b5359b9_25 e = .yes :=
  review_iff check_3a961b5359b9_25 e
example : tests check_3a961b5359b9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十二条（节选）　行政执法人员应当持证上岗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c25e84629db_12 : Rule :=
  ⟨"行政执法人员", "行政执法人员", "", "持证上岗", .duty⟩
theorem rule_5c25e84629db_12 (e : Evidence) :
    review check_5c25e84629db_12 e = outcome check_5c25e84629db_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c25e84629db_12.context = .yes ∧ e.party check_5c25e84629db_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c25e84629db_12.action = .yes ∧ qualification check_5c25e84629db_12 e = .yes :=
  review_iff check_5c25e84629db_12 e
example : tests check_5c25e84629db_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第十一条（节选）　省人民政府应当建立健全政府主导制定的标准与市场自主制定的标准协同发展、协调配套的标准体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d187b069b10_11 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "建立健全政府主导制定的标准与市场自主制定的标准协同发展、协调配套的标准体系", .duty⟩
theorem rule_6d187b069b10_11 (e : Evidence) :
    review check_6d187b069b10_11 e = outcome check_6d187b069b10_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d187b069b10_11.context = .yes ∧ e.party check_6d187b069b10_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d187b069b10_11.action = .yes ∧ qualification check_6d187b069b10_11 e = .yes :=
  review_iff check_6d187b069b10_11 e
example : tests check_6d187b069b10_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第九条（节选）　发生交通事故、自然灾害以及其他突发事件，需要承担应急运输任务的，经营者应当服从县级以上人民政府及其交通、公安等主管部门的统一调度和指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c94a8a8a5c2_9 : Rule :=
  ⟨"发生交通事故、自然灾害以及其他突发事件，需要承担应急运输任务的", "经营者", "", "服从县级以上人民政府及其交通、公安等主管部门的统一调度和指挥", .duty⟩
theorem rule_6c94a8a8a5c2_9 (e : Evidence) :
    review check_6c94a8a8a5c2_9 e = outcome check_6c94a8a8a5c2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c94a8a8a5c2_9.context = .yes ∧ e.party check_6c94a8a8a5c2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c94a8a8a5c2_9.action = .yes ∧ qualification check_6c94a8a8a5c2_9 e = .yes :=
  review_iff check_6c94a8a8a5c2_9 e
example : tests check_6c94a8a8a5c2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三十五条（节选）　运管机构工作人员应当重点在道路运输及相关业务的经营场所、客货集散地和省人民政府批准设置的公路超限检测站站区进行监督检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c94a8a8a5c2_35 : Rule :=
  ⟨"运管机构工作人员", "运管机构工作人员", "", "重点在道路运输及相关业务的经营场所、客货集散地和省人民政府批准设置的公路超限检测站站区进行监督检查", .duty⟩
theorem rule_6c94a8a8a5c2_35 (e : Evidence) :
    review check_6c94a8a8a5c2_35 e = outcome check_6c94a8a8a5c2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c94a8a8a5c2_35.context = .yes ∧ e.party check_6c94a8a8a5c2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c94a8a8a5c2_35.action = .yes ∧ qualification check_6c94a8a8a5c2_35 e = .yes :=
  review_iff check_6c94a8a8a5c2_35 e
example : tests check_6c94a8a8a5c2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十三条（节选）　邮政管理部门、公安机关、国家安全机关和海关应当加强邮政行业安全管理制度和安全知识的宣传，提高从业人员的安全意识、安全操作技能，增强公众使用寄递服务的安全意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9507505cfe_43 : Rule :=
  ⟨"邮政管理部门、公安机关、国家安全机关和海关", "本分句依上下文确定的适用主体", "", "加强邮政行业安全管理制度和安全知识的宣传，提高从业人员的安全意识、安全操作技能，增强公众使用寄递服务的安全意识", .duty⟩
theorem rule_2c9507505cfe_43 (e : Evidence) :
    review check_2c9507505cfe_43 e = outcome check_2c9507505cfe_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9507505cfe_43.context = .yes ∧ e.party check_2c9507505cfe_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9507505cfe_43.action = .yes ∧ qualification check_2c9507505cfe_43 e = .yes :=
  review_iff check_2c9507505cfe_43 e
example : tests check_2c9507505cfe_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十条（节选）　上级人民政府对铁路安全管理责任落实不到位、工作不力的下级人民政府及其部门和有关责任单位负责人可以采取约谈、通报等方式，督促落实责任、整改问题、消除隐患。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de1fa597a792_50 : Rule :=
  ⟨"上级人民政府对铁路安全管理责任落实不到位、工作不力的下级人民政府及其部门和有关责任单位负责人", "上级人民政府对铁路安全管理责任落实不到位、工作不力的下级人民政府及其部门和有关责任单位负责人", "", "采取约谈、通报等方式，督促落实责任、整改问题、消除隐患", .choice⟩
theorem rule_de1fa597a792_50 (e : Evidence) :
    review check_de1fa597a792_50 e = outcome check_de1fa597a792_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_de1fa597a792_50.context = .yes ∧ e.party check_de1fa597a792_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de1fa597a792_50.action = .yes ∧ qualification check_de1fa597a792_50 e = .yes :=
  review_iff check_de1fa597a792_50 e
example : tests check_de1fa597a792_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十五条（节选）　作业人员应当具备作业安全和污染防治相关的专业知识和技能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dcb054b2bcb_15 : Rule :=
  ⟨"作业人员", "作业人员", "", "具备作业安全和污染防治相关的专业知识和技能", .duty⟩
theorem rule_5dcb054b2bcb_15 (e : Evidence) :
    review check_5dcb054b2bcb_15 e = outcome check_5dcb054b2bcb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcb054b2bcb_15.context = .yes ∧ e.party check_5dcb054b2bcb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcb054b2bcb_15.action = .yes ∧ qualification check_5dcb054b2bcb_15 e = .yes :=
  review_iff check_5dcb054b2bcb_15 e
example : tests check_5dcb054b2bcb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五条（节选）　非物质文化遗产保护、保存工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导和社会参与，与建设文化强省的战略目标相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2bdfbe7f95fd_5 : Rule :=
  ⟨"非物质文化遗产保护、保存工作", "非物质文化遗产保护、保存工作", "", "贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导和社会参与，与建设文化强省的战略目标相适应", .duty⟩
theorem rule_2bdfbe7f95fd_5 (e : Evidence) :
    review check_2bdfbe7f95fd_5 e = outcome check_2bdfbe7f95fd_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bdfbe7f95fd_5.context = .yes ∧ e.party check_2bdfbe7f95fd_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bdfbe7f95fd_5.action = .yes ∧ qualification check_2bdfbe7f95fd_5 e = .yes :=
  review_iff check_2bdfbe7f95fd_5 e
example : tests check_2bdfbe7f95fd_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十一条（节选）　司法行政部门应当发挥戒治康复场所作用，依法面向滥用未列入国家规定管制的成瘾性物质的未成年人，提供戒断治疗和康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc90dae5a2f_31 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "", "发挥戒治康复场所作用，依法面向滥用未列入国家规定管制的成瘾性物质的未成年人，提供戒断治疗和康复服务", .duty⟩
theorem rule_cfc90dae5a2f_31 (e : Evidence) :
    review check_cfc90dae5a2f_31 e = outcome check_cfc90dae5a2f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_31.context = .yes ∧ e.party check_cfc90dae5a2f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_31.action = .yes ∧ qualification check_cfc90dae5a2f_31 e = .yes :=
  review_iff check_cfc90dae5a2f_31 e
example : tests check_cfc90dae5a2f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十一条（节选）　社区矫正机构应当针对未成年社区矫正对象的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康的监督管理措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc90dae5a2f_51 : Rule :=
  ⟨"社区矫正机构", "社区矫正机构", "", "针对未成年社区矫正对象的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康的监督管理措施", .duty⟩
theorem rule_cfc90dae5a2f_51 (e : Evidence) :
    review check_cfc90dae5a2f_51 e = outcome check_cfc90dae5a2f_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_51.context = .yes ∧ e.party check_cfc90dae5a2f_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_51.action = .yes ∧ qualification check_cfc90dae5a2f_51 e = .yes :=
  review_iff check_cfc90dae5a2f_51 e
example : tests check_cfc90dae5a2f_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六条（节选）　县级人民政府食品安全监督管理部门可以在乡镇或者特定区域设立派出机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73230c315ebb_6 : Rule :=
  ⟨"县级人民政府食品安全监督管理部门", "县级人民政府食品安全监督管理部门", "", "在乡镇或者特定区域设立派出机构", .choice⟩
theorem rule_73230c315ebb_6 (e : Evidence) :
    review check_73230c315ebb_6 e = outcome check_73230c315ebb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_73230c315ebb_6.context = .yes ∧ e.party check_73230c315ebb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73230c315ebb_6.action = .yes ∧ qualification check_73230c315ebb_6 e = .yes :=
  review_iff check_73230c315ebb_6 e
example : tests check_73230c315ebb_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十一条（节选）　食用农产品进入集中交易市场销售，销售者应当提供身份证明、产地证明或者购货凭证、合格证明文件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73230c315ebb_31 : Rule :=
  ⟨"食用农产品进入集中交易市场销售，销售者", "本分句依上下文确定的适用主体", "", "提供身份证明、产地证明或者购货凭证、合格证明文件", .duty⟩
theorem rule_73230c315ebb_31 (e : Evidence) :
    review check_73230c315ebb_31 e = outcome check_73230c315ebb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_73230c315ebb_31.context = .yes ∧ e.party check_73230c315ebb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73230c315ebb_31.action = .yes ∧ qualification check_73230c315ebb_31 e = .yes :=
  review_iff check_73230c315ebb_31 e
example : tests check_73230c315ebb_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十四条（节选）　食品安全监督管理部门在监督检查中发现食品生产经营者或者食用农产品销售者存在严重违法行为，可以将违法生产经营者、违法事项、行政处理决定等内容在其生产经营场所进行公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73230c315ebb_64 : Rule :=
  ⟨"食品安全监督管理部门在监督检查中发现食品生产经营者或者食用农产品销售者存在严重违法行为，", "本分句依上下文确定的适用主体", "", "将违法生产经营者、违法事项、行政处理决定等内容在其生产经营场所进行公布", .choice⟩
theorem rule_73230c315ebb_64 (e : Evidence) :
    review check_73230c315ebb_64 e = outcome check_73230c315ebb_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_73230c315ebb_64.context = .yes ∧ e.party check_73230c315ebb_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73230c315ebb_64.action = .yes ∧ qualification check_73230c315ebb_64 e = .yes :=
  review_iff check_73230c315ebb_64 e
example : tests check_73230c315ebb_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十四条（节选）　控制区内原有的合法的建筑物、构筑物需要拆迁的，高速公路经营管理者应当依法给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3ba3e7c2f82_34 : Rule :=
  ⟨"控制区内原有的合法的建筑物、构筑物需要拆迁的，高速公路经营管理者", "本分句依上下文确定的适用主体", "依法", "给予补偿", .duty⟩
theorem rule_b3ba3e7c2f82_34 (e : Evidence) :
    review check_b3ba3e7c2f82_34 e = outcome check_b3ba3e7c2f82_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3ba3e7c2f82_34.context = .yes ∧ e.party check_b3ba3e7c2f82_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3ba3e7c2f82_34.action = .yes ∧ qualification check_b3ba3e7c2f82_34 e = .yes :=
  review_iff check_b3ba3e7c2f82_34 e
example : tests check_b3ba3e7c2f82_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
