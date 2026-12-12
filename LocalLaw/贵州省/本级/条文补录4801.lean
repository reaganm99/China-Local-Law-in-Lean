import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第四条（节选）　对产品质量管理先进和产品质量达到国际先进水平、成绩显著的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_aa7ebbb6ff91_4 : Rule :=
  ⟨"对", "产品质量管理先进和产品质量达到国际先进水平、成绩显著的", true, true, "，给予", .reward⟩
theorem rule_aa7ebbb6ff91_4 (e : Evidence) :
    review check_aa7ebbb6ff91_4 e = .reward ↔ ready check_aa7ebbb6ff91_4 e :=
  ready_iff check_aa7ebbb6ff91_4 e
example : tests check_aa7ebbb6ff91_4 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第十一条（节选）　对优秀民族文化传承发展作出突出贡献的单位和个人，由县级以上人民政府按照国家和省的有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_e4d9db9a20ae_11 : Rule :=
  ⟨"对", "优秀民族文化传承发展作出突出贡献的", true, true, "，由县级以上人民政府按照国家和省的有关规定予以", .combined⟩
theorem rule_e4d9db9a20ae_11 (e : Evidence) :
    review check_e4d9db9a20ae_11 e = .combined ↔ ready check_e4d9db9a20ae_11 e :=
  ready_iff check_e4d9db9a20ae_11 e
example : tests check_e4d9db9a20ae_11 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十四条（节选）　对在促进民族团结进步事业中作出显著成绩和突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_35fdb7b54d77_34 : Rule :=
  ⟨"对", "在促进民族团结进步事业中作出显著成绩和突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_35fdb7b54d77_34 (e : Evidence) :
    review check_35fdb7b54d77_34 e = .listed ↔ ready check_35fdb7b54d77_34 e :=
  ready_iff check_35fdb7b54d77_34 e
example : tests check_35fdb7b54d77_34 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第六条（节选）　县级以上人民政府对在促进科技成果转化工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cbe903034ad2_6 : Rule :=
  ⟨"县级以上人民政府对", "在促进科技成果转化工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_cbe903034ad2_6 (e : Evidence) :
    review check_cbe903034ad2_6 e = .both ↔ ready check_cbe903034ad2_6 e :=
  ready_iff check_cbe903034ad2_6 e
example : tests check_cbe903034ad2_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第九条（节选）　对养老服务工作成绩显著的单位和个人，由县级以上人民政府按照国家和省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_452161a4cf5b_9 : Rule :=
  ⟨"对", "养老服务工作成绩显著的", true, true, "，由县级以上人民政府按照国家和省有关规定给予", .either⟩
theorem rule_452161a4cf5b_9 (e : Evidence) :
    review check_452161a4cf5b_9 e = .either ↔ ready check_452161a4cf5b_9 e :=
  ready_iff check_452161a4cf5b_9 e
example : tests check_452161a4cf5b_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第六条（节选）　对在农业机械化事业中做出显著成绩的单位和个人，由县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ab3ae86e2ad9_6 : Rule :=
  ⟨"对", "在农业机械化事业中做出显著成绩的", true, true, "，由县级以上人民政府给予", .both⟩
theorem rule_ab3ae86e2ad9_6 (e : Evidence) :
    review check_ab3ae86e2ad9_6 e = .both ↔ ready check_ab3ae86e2ad9_6 e :=
  ready_iff check_ab3ae86e2ad9_6 e
example : tests check_ab3ae86e2ad9_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第十条（节选）　县级以上人民政府对保护古树名木大树成绩显著的单位或者个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e79eae5b1b8a_10 : Rule :=
  ⟨"县级以上人民政府对", "保护古树名木大树成绩显著的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_e79eae5b1b8a_10 (e : Evidence) :
    review check_e79eae5b1b8a_10 e = .both ↔ ready check_e79eae5b1b8a_10 e :=
  ready_iff check_e79eae5b1b8a_10 e
example : tests check_e79eae5b1b8a_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第九条（节选）　县级以上人民政府对在古茶树保护、管理、研究和开发利用工作中作出显著成绩的单位和个人，按国家和省的有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_6ef9cc845d8f_9 : Rule :=
  ⟨"县级以上人民政府对", "在古茶树保护、管理、研究和开发利用工作中作出显著成绩的", true, true, "，按国家和省的有关规定给予", .combined⟩
theorem rule_6ef9cc845d8f_9 (e : Evidence) :
    review check_6ef9cc845d8f_9 e = .combined ↔ ready check_6ef9cc845d8f_9 e :=
  ready_iff check_6ef9cc845d8f_9 e
example : tests check_6ef9cc845d8f_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第七条（节选）　对在土地整治工作中取得显著成绩的单位和个人，按照国家有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_02ae5f3ccc9d_7 : Rule :=
  ⟨"对", "在土地整治工作中取得显著成绩的", true, true, "，按照国家有关规定予以", .both⟩
theorem rule_02ae5f3ccc9d_7 (e : Evidence) :
    review check_02ae5f3ccc9d_7 e = .both ↔ ready check_02ae5f3ccc9d_7 e :=
  ready_iff check_02ae5f3ccc9d_7 e
example : tests check_02ae5f3ccc9d_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十六条（节选）　对在地方志工作中作出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_351b49f9a7e9_26 : Rule :=
  ⟨"对", "在地方志工作中作出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_351b49f9a7e9_26 (e : Evidence) :
    review check_351b49f9a7e9_26 e = .both ↔ ready check_351b49f9a7e9_26 e :=
  ready_iff check_351b49f9a7e9_26 e
example : tests check_351b49f9a7e9_26 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十三条（节选）　对在改善安全生产条件、防止生产安全事故、参加抢险救援、研究和推广应用安全生产先进科学技术、安全生产监督管理等方面取得显著成绩的单位和个人，由县级以上人民政府依法给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_440172a91365_13 : Rule :=
  ⟨"对", "在改善安全生产条件、防止生产安全事故、参加抢险救援、研究和推广应用安全生产先进科学技术、安全生产监督管理等方面取得显著成绩的", true, true, "，由县级以上人民政府依法给予", .either⟩
theorem rule_440172a91365_13 (e : Evidence) :
    review check_440172a91365_13 e = .either ↔ ready check_440172a91365_13 e :=
  ready_iff check_440172a91365_13 e
example : tests check_440172a91365_13 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第九条（节选）　对保护安顺屯堡文化遗产成绩显著的单位和个人，由安顺屯堡所在地县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f0a9db752601_9 : Rule :=
  ⟨"对", "保护安顺屯堡文化遗产成绩显著的", true, true, "，由安顺屯堡所在地县级以上人民政府给予", .both⟩
theorem rule_f0a9db752601_9 (e : Evidence) :
    review check_f0a9db752601_9 e = .both ↔ ready check_f0a9db752601_9 e :=
  ready_iff check_f0a9db752601_9 e
example : tests check_f0a9db752601_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第四条（节选）　对执行本条例成绩显著的单位和个人，县级以上人民政府或者广播电视行政管理部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_375899f30040_4 : Rule :=
  ⟨"对", "执行本条例成绩显著的", true, true, "，县级以上人民政府或者广播电视行政管理部门给予", .both⟩
theorem rule_375899f30040_4 (e : Evidence) :
    review check_375899f30040_4 e = .both ↔ ready check_375899f30040_4 e :=
  ready_iff check_375899f30040_4 e
example : tests check_375899f30040_4 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第九条（节选）　对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_97a7792f7b11_9 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用等方面做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_97a7792f7b11_9 (e : Evidence) :
    review check_97a7792f7b11_9 e = .listed ↔ ready check_97a7792f7b11_9 e :=
  ready_iff check_97a7792f7b11_9 e
example : tests check_97a7792f7b11_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第十条（节选）　各级人民政府和有关部门对发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0cb752a9e8f6_10 : Rule :=
  ⟨"各级人民政府和有关部门对", "发展残疾人事业、为残疾人服务做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_0cb752a9e8f6_10 (e : Evidence) :
    review check_0cb752a9e8f6_10 e = .both ↔ ready check_0cb752a9e8f6_10 e :=
  ready_iff check_0cb752a9e8f6_10 e
example : tests check_0cb752a9e8f6_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第六条（节选）　各级人民政府对在母婴保健工作中做出显著成绩的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_2cdefc8ea881_6 : Rule :=
  ⟨"各级人民政府对", "在母婴保健工作中做出显著成绩的", true, true, "，应当给予", .either⟩
theorem rule_2cdefc8ea881_6 (e : Evidence) :
    review check_2cdefc8ea881_6 e = .either ↔ ready check_2cdefc8ea881_6 e :=
  ready_iff check_2cdefc8ea881_6 e
example : tests check_2cdefc8ea881_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第七条（节选）　各级人民政府和气象主管机构对在气象工作中做出显著成绩的单位或者个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f284913e1242_7 : Rule :=
  ⟨"各级人民政府和气象主管机构对", "在气象工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_f284913e1242_7 (e : Evidence) :
    review check_f284913e1242_7 e = .both ↔ ready check_f284913e1242_7 e :=
  ready_iff check_f284913e1242_7 e
example : tests check_f284913e1242_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第七条（节选）　对在河道保护和管理方面成绩显著的单位和个人，按照国家和省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_e26f067e61cc_7 : Rule :=
  ⟨"对", "在河道保护和管理方面成绩显著的", true, true, "，按照国家和省有关规定给予", .combined⟩
theorem rule_e26f067e61cc_7 (e : Evidence) :
    review check_e26f067e61cc_7 e = .combined ↔ ready check_e26f067e61cc_7 e :=
  ready_iff check_e26f067e61cc_7 e
example : tests check_e26f067e61cc_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第七条（节选）　对矛盾纠纷多元化解工作成绩显著的单位和个人，县级以上人民政府和有关部门按照国家和省的有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5c30ecbae853_7 : Rule :=
  ⟨"对", "矛盾纠纷多元化解工作成绩显著的", true, true, "，县级以上人民政府和有关部门按照国家和省的有关规定给予", .listed⟩
theorem rule_5c30ecbae853_7 (e : Evidence) :
    review check_5c30ecbae853_7 e = .listed ↔ ready check_5c30ecbae853_7 e :=
  ready_iff check_5c30ecbae853_7 e
example : tests check_5c30ecbae853_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十条（节选）　对在矿产资源勘查、开采、保护、选冶、精深加工、综合利用和矿区生态修复中做出突出贡献以及在矿产资源相关领域科技创新等方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7d8b127ab40a_10 : Rule :=
  ⟨"对", "在矿产资源勘查、开采、保护、选冶、精深加工、综合利用和矿区生态修复中做出突出贡献以及在矿产资源相关领域科技创新等方面取得显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_7d8b127ab40a_10 (e : Evidence) :
    review check_7d8b127ab40a_10 e = .listed ↔ ready check_7d8b127ab40a_10 e :=
  ready_iff check_7d8b127ab40a_10 e
example : tests check_7d8b127ab40a_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第九条（节选）　对社会科学普及事业作出突出贡献的单位和个人，按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fe6b11dfd193_9 : Rule :=
  ⟨"对", "社会科学普及事业作出突出贡献的", true, true, "，按照国家和省有关规定予以", .both⟩
theorem rule_fe6b11dfd193_9 (e : Evidence) :
    review check_fe6b11dfd193_9 e = .both ↔ ready check_fe6b11dfd193_9 e :=
  ready_iff check_fe6b11dfd193_9 e
example : tests check_fe6b11dfd193_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第七条（节选）　对在科协活动中做出突出贡献的单位和个人，按照国家和省的规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_bd5939e331e1_7 : Rule :=
  ⟨"对", "在科协活动中做出突出贡献的", true, true, "，按照国家和省的规定给予", .listed⟩
theorem rule_bd5939e331e1_7 (e : Evidence) :
    review check_bd5939e331e1_7 e = .listed ↔ ready check_bd5939e331e1_7 e :=
  ready_iff check_bd5939e331e1_7 e
example : tests check_bd5939e331e1_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第九条（节选）　县级以上人民政府对在科普工作中作出贡献的单位或者个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6256590e2fc5_9 : Rule :=
  ⟨"县级以上人民政府对", "在科普工作中作出贡献的", true, true, "，应当给予", .both⟩
theorem rule_6256590e2fc5_9 (e : Evidence) :
    review check_6256590e2fc5_9 e = .both ↔ ready check_6256590e2fc5_9 e :=
  ready_iff check_6256590e2fc5_9 e
example : tests check_6256590e2fc5_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第二十四条（节选）　对老年教育工作做出突出贡献的单位和个人，按照国家和省的有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_ea27cbe79a97_24 : Rule :=
  ⟨"对", "老年教育工作做出突出贡献的", true, true, "，按照国家和省的有关规定给予", .listed⟩
theorem rule_ea27cbe79a97_24 (e : Evidence) :
    review check_ea27cbe79a97_24 e = .listed ↔ ready check_ea27cbe79a97_24 e :=
  ready_iff check_ea27cbe79a97_24 e
example : tests check_ea27cbe79a97_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第九条（节选）　对在职业教育工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9955a6bf07c3_9 : Rule :=
  ⟨"对", "在职业教育工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_9955a6bf07c3_9 (e : Evidence) :
    review check_9955a6bf07c3_9 e = .listed ↔ ready check_9955a6bf07c3_9 e :=
  ready_iff check_9955a6bf07c3_9 e
example : tests check_9955a6bf07c3_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十二条（节选）　对在自然灾害防治工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_46c6e8b741f1_12 : Rule :=
  ⟨"对", "在自然灾害防治工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_46c6e8b741f1_12 (e : Evidence) :
    review check_46c6e8b741f1_12 e = .listed ↔ ready check_46c6e8b741f1_12 e :=
  ready_iff check_46c6e8b741f1_12 e
example : tests check_46c6e8b741f1_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第八条（节选）　对节约用水成绩显著的单位和个人，由县级以上人民政府按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ee156d4894e9_8 : Rule :=
  ⟨"对", "节约用水成绩显著的", true, true, "，由县级以上人民政府按照国家和省有关规定予以", .both⟩
theorem rule_ee156d4894e9_8 (e : Evidence) :
    review check_ee156d4894e9_8 e = .both ↔ ready check_ee156d4894e9_8 e :=
  ready_iff check_ee156d4894e9_8 e
example : tests check_ee156d4894e9_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第八条（节选）　对在黔中水利枢纽工程保护中做出突出贡献的单位和个人，按照国家有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_707974229dac_8 : Rule :=
  ⟨"对", "在黔中水利枢纽工程保护中做出突出贡献的", true, true, "，按照国家有关规定给予", .either⟩
theorem rule_707974229dac_8 (e : Evidence) :
    review check_707974229dac_8 e = .either ↔ ready check_707974229dac_8 e :=
  ready_iff check_707974229dac_8 e
example : tests check_707974229dac_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
