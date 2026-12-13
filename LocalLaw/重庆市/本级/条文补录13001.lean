import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十七条（节选）　基层法律服务所应当在乡镇设立，根据需要也可以在街道设立。
同句分段核对义务与可选行为
-/
def check_6ddbca4bca15_27 : Rule :=
  ⟨⟨"基层法律服务所", .duty, "在乡镇设立"⟩, ⟨"根据需要也", .option, "在街道设立"⟩⟩
theorem rule_6ddbca4bca15_27 (a b : Evidence) :
    review check_6ddbca4bca15_27 a b =
      (interpret check_6ddbca4bca15_27.first.mode .yes, interpret check_6ddbca4bca15_27.second.mode .yes) ↔
      (a.applies check_6ddbca4bca15_27.first = .yes ∧ a.occurrence check_6ddbca4bca15_27.first = .yes) ∧
      (b.applies check_6ddbca4bca15_27.second = .yes ∧ b.occurrence check_6ddbca4bca15_27.second = .yes) :=
  review_iff check_6ddbca4bca15_27 a b
example : tests check_6ddbca4bca15_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十三条（节选）　各级人民政府应当逐步提高对农业技术推广的投入，财政预算内用于农业技术推广的资金应当随着财政收入的增加而增加。
同句分段核对义务与义务
-/
def check_103868b70616_23 : Rule :=
  ⟨⟨"各级人民政府", .duty, "逐步提高对农业技术推广的投入"⟩, ⟨"财政预算内用于农业技术推广的资金", .duty, "随着财政收入的增加而增加"⟩⟩
theorem rule_103868b70616_23 (a b : Evidence) :
    review check_103868b70616_23 a b =
      (interpret check_103868b70616_23.first.mode .yes, interpret check_103868b70616_23.second.mode .yes) ↔
      (a.applies check_103868b70616_23.first = .yes ∧ a.occurrence check_103868b70616_23.first = .yes) ∧
      (b.applies check_103868b70616_23.second = .yes ∧ b.occurrence check_103868b70616_23.second = .yes) :=
  review_iff check_103868b70616_23 a b
example : tests check_103868b70616_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第七条（节选）　国旗、旗杆的尺度比例应当适当，旗台、旗杆的式样和颜色应当简约庄重，并与使用目的、周围建筑、周边环境相适应。
同句分段核对义务与义务
-/
def check_493407d72339_7 : Rule :=
  ⟨⟨"国旗、旗杆的尺度比例", .duty, "适当"⟩, ⟨"旗台、旗杆的式样和颜色", .duty, "简约庄重，并与使用目的、周围建筑、周边环境相适应"⟩⟩
theorem rule_493407d72339_7 (a b : Evidence) :
    review check_493407d72339_7 a b =
      (interpret check_493407d72339_7.first.mode .yes, interpret check_493407d72339_7.second.mode .yes) ↔
      (a.applies check_493407d72339_7.first = .yes ∧ a.occurrence check_493407d72339_7.first = .yes) ∧
      (b.applies check_493407d72339_7.second = .yes ∧ b.occurrence check_493407d72339_7.second = .yes) :=
  review_iff check_493407d72339_7 a b
example : tests check_493407d72339_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十三条（节选）　室外悬挂国旗，应当将国旗置于建筑物门首或者其他显著位置，国旗旗面门幅下沿应当高于地面2.5米以上。
同句分段核对义务与义务
-/
def check_493407d72339_13 : Rule :=
  ⟨⟨"室外悬挂国旗，", .duty, "将国旗置于建筑物门首或者其他显著位置"⟩, ⟨"国旗旗面门幅下沿", .duty, "高于地面2.5米以上"⟩⟩
theorem rule_493407d72339_13 (a b : Evidence) :
    review check_493407d72339_13 a b =
      (interpret check_493407d72339_13.first.mode .yes, interpret check_493407d72339_13.second.mode .yes) ↔
      (a.applies check_493407d72339_13.first = .yes ∧ a.occurrence check_493407d72339_13.first = .yes) ∧
      (b.applies check_493407d72339_13.second = .yes ∧ b.occurrence check_493407d72339_13.second = .yes) :=
  review_iff check_493407d72339_13 a b
example : tests check_493407d72339_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十五条（节选）　机关、团体、企业事业单位和其他组织应当按照规定的期限和要求向档案馆移交档案，档案馆不得拒绝接收。
同句分段核对义务与禁止
-/
def check_c2fc4ef72123_15 : Rule :=
  ⟨⟨"机关、团体、企业事业单位和其他组织", .duty, "按照规定的期限和要求向档案馆移交档案"⟩, ⟨"档案馆", .ban, "拒绝接收"⟩⟩
theorem rule_c2fc4ef72123_15 (a b : Evidence) :
    review check_c2fc4ef72123_15 a b =
      (interpret check_c2fc4ef72123_15.first.mode .yes, interpret check_c2fc4ef72123_15.second.mode .yes) ↔
      (a.applies check_c2fc4ef72123_15.first = .yes ∧ a.occurrence check_c2fc4ef72123_15.first = .yes) ∧
      (b.applies check_c2fc4ef72123_15.second = .yes ∧ b.occurrence check_c2fc4ef72123_15.second = .yes) :=
  review_iff check_c2fc4ef72123_15 a b
example : tests check_c2fc4ef72123_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十九条（节选）　配套建设无障碍设施，应当与建设项目同时设计、同时施工、同时验收使用，所需经费应当纳入建设项目经费预算。
同句分段核对义务与义务
-/
def check_f2bf49c1e2d0_39 : Rule :=
  ⟨⟨"配套建设无障碍设施，", .duty, "与建设项目同时设计、同时施工、同时验收使用"⟩, ⟨"所需经费", .duty, "纳入建设项目经费预算"⟩⟩
theorem rule_f2bf49c1e2d0_39 (a b : Evidence) :
    review check_f2bf49c1e2d0_39 a b =
      (interpret check_f2bf49c1e2d0_39.first.mode .yes, interpret check_f2bf49c1e2d0_39.second.mode .yes) ↔
      (a.applies check_f2bf49c1e2d0_39.first = .yes ∧ a.occurrence check_f2bf49c1e2d0_39.first = .yes) ∧
      (b.applies check_f2bf49c1e2d0_39.second = .yes ∧ b.occurrence check_f2bf49c1e2d0_39.second = .yes) :=
  review_iff check_f2bf49c1e2d0_39 a b
example : tests check_f2bf49c1e2d0_39 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三十三条（节选）　在河道管理范围内建设湿地公园等生态环境工程，建设单位应当修建防洪撤离通道，有关设施应当符合河道行洪要求。
同句分段核对义务与义务
-/
def check_d67616795869_33 : Rule :=
  ⟨⟨"在河道管理范围内建设湿地公园等生态环境工程，建设单位", .duty, "修建防洪撤离通道"⟩, ⟨"有关设施", .duty, "符合河道行洪要求"⟩⟩
theorem rule_d67616795869_33 (a b : Evidence) :
    review check_d67616795869_33 a b =
      (interpret check_d67616795869_33.first.mode .yes, interpret check_d67616795869_33.second.mode .yes) ↔
      (a.applies check_d67616795869_33.first = .yes ∧ a.occurrence check_d67616795869_33.first = .yes) ∧
      (b.applies check_d67616795869_33.second = .yes ∧ b.occurrence check_d67616795869_33.second = .yes) :=
  review_iff check_d67616795869_33 a b
example : tests check_d67616795869_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十六条（节选）　区县（自治县）林业主管部门应当对重要湿地勘界立标并与生态保护红线衔接，界标应当标明湿地名称、保护级别、保护范围、设立单位等内容。
同句分段核对义务与义务
-/
def check_9640681e89ec_16 : Rule :=
  ⟨⟨"区县（自治县）林业主管部门", .duty, "对重要湿地勘界立标并与生态保护红线衔接"⟩, ⟨"界标", .duty, "标明湿地名称、保护级别、保护范围、设立单位等内容"⟩⟩
theorem rule_9640681e89ec_16 (a b : Evidence) :
    review check_9640681e89ec_16 a b =
      (interpret check_9640681e89ec_16.first.mode .yes, interpret check_9640681e89ec_16.second.mode .yes) ↔
      (a.applies check_9640681e89ec_16.first = .yes ∧ a.occurrence check_9640681e89ec_16.first = .yes) ∧
      (b.applies check_9640681e89ec_16.second = .yes ∧ b.occurrence check_9640681e89ec_16.second = .yes) :=
  review_iff check_9640681e89ec_16 a b
example : tests check_9640681e89ec_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十二条（节选）　用人单位拖欠或者未足额支付劳动报酬的，以及不履行劳动报酬、经济补偿调解协议书的，职工可以依法向当地人民法院申请支付令，人民法院应当及时受理并依法发出支付令。
同句分段核对可选行为与义务
-/
def check_a8a6f7291199_52 : Rule :=
  ⟨⟨"用人单位拖欠或者未足额支付劳动报酬的，以及不履行劳动报酬、经济补偿调解协议书的，职工", .option, "依法向当地人民法院申请支付令"⟩, ⟨"人民法院", .duty, "及时受理并依法发出支付令"⟩⟩
theorem rule_a8a6f7291199_52 (a b : Evidence) :
    review check_a8a6f7291199_52 a b =
      (interpret check_a8a6f7291199_52.first.mode .yes, interpret check_a8a6f7291199_52.second.mode .yes) ↔
      (a.applies check_a8a6f7291199_52.first = .yes ∧ a.occurrence check_a8a6f7291199_52.first = .yes) ∧
      (b.applies check_a8a6f7291199_52.second = .yes ∧ b.occurrence check_a8a6f7291199_52.second = .yes) :=
  review_iff check_a8a6f7291199_52 a b
example : tests check_a8a6f7291199_52 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十四条（节选）　邮政专用车辆应当按照规定喷涂邮政专用标志色和“中国邮政”标志，其他车辆不得喷涂。
同句分段核对义务与禁止
-/
def check_579a902cfc87_34 : Rule :=
  ⟨⟨"邮政专用车辆", .duty, "按照规定喷涂邮政专用标志色和“中国邮政”标志"⟩, ⟨"其他车辆", .ban, "喷涂"⟩⟩
theorem rule_579a902cfc87_34 (a b : Evidence) :
    review check_579a902cfc87_34 a b =
      (interpret check_579a902cfc87_34.first.mode .yes, interpret check_579a902cfc87_34.second.mode .yes) ↔
      (a.applies check_579a902cfc87_34.first = .yes ∧ a.occurrence check_579a902cfc87_34.first = .yes) ∧
      (b.applies check_579a902cfc87_34.second = .yes ∧ b.occurrence check_579a902cfc87_34.second = .yes) :=
  review_iff check_579a902cfc87_34 a b
example : tests check_579a902cfc87_34 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
