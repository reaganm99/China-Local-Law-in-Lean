import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十条（节选）　制止无效的，应当报告市场监督管理、商务等部门。
分句条件义务
-/
def check_d798d109d404_10 : Branch := ⟨.d, "制止无效的", "", "报告市场监督管理、商务等部门", ""⟩
theorem rule_d798d109d404_10 (e) :
    evaluate check_d798d109d404_10 e = .opposed ↔ Violated check_d798d109d404_10 e :=
  conflict_iff _ _
example : tests check_d798d109d404_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十三条（节选）　自然资源和规划主管部门编制详细规划时，应当根据中小学校、幼儿园布局规划预留建设用地，核定用地位置和界线。
分句条件义务
-/
def check_27540e950a77_13 : Branch := ⟨.d, "自然资源和规划主管部门编制详细规划时", "", "根据中小学校、幼儿园布局规划预留建设用地，核定用地位置和界线", ""⟩
theorem rule_27540e950a77_13 (e) :
    evaluate check_27540e950a77_13 e = .opposed ↔ Violated check_27540e950a77_13 e :=
  conflict_iff _ _
example : tests check_27540e950a77_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十二条（节选）　毗邻中小学校、幼儿园预留用地的，不得影响中小学校、幼儿园规划建设的实施。
分句条件禁止
-/
def check_27540e950a77_22 : Branch := ⟨.b, "毗邻中小学校、幼儿园预留用地的", "", "影响中小学校、幼儿园规划建设的实施", ""⟩
theorem rule_27540e950a77_22 (e) :
    evaluate check_27540e950a77_22 e = .opposed ↔ Violated check_27540e950a77_22 e :=
  conflict_iff _ _
example : tests check_27540e950a77_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十五条（节选）　因城市建设确需临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当在开工七日前书面告知相关中小学校、幼儿园，并采取相应的安全通行措施。
条件下的两项义务
-/
def check_27540e950a77_25 : Branch := ⟨.dd, "因城市建设确需临时开挖、截断中小学校、幼儿园外部通行道路的", "建设单位", "在开工七日前书面告知相关中小学校、幼儿园", "采取相应的安全通行措施"⟩
theorem rule_27540e950a77_25 (e) :
    evaluate check_27540e950a77_25 e = .opposed ↔ Violated check_27540e950a77_25 e :=
  conflict_iff _ _
example : tests check_27540e950a77_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十七条（节选）　开发建设单位配建中小学校、幼儿园的，自然资源和规划主管部门应当将配建中小学校、幼儿园的用地面积、建筑面积、绿地率等指标及产权归属等事项纳入建设用地规划条件，作为国有土地使用权出让公告内容。
分句条件义务
-/
def check_27540e950a77_27 : Branch := ⟨.d, "开发建设单位配建中小学校、幼儿园的", "自然资源和规划主管部门", "将配建中小学校、幼儿园的用地面积、建筑面积、绿地率等指标及产权归属等事项纳入建设用地规划条件，作为国有土地使用权出让公告内容", ""⟩
theorem rule_27540e950a77_27 (e) :
    evaluate check_27540e950a77_27 e = .opposed ↔ Violated check_27540e950a77_27 e :=
  conflict_iff _ _
example : tests check_27540e950a77_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第三十三条（节选）　未设置非机动车停放区的，不得妨碍其他车辆和行人通行，不得影响市容环境。
条件下的两项禁止
-/
def check_7ae6a03363fe_33 : Branch := ⟨.bb, "未设置非机动车停放区的", "", "妨碍其他车辆和行人通行", "影响市容环境"⟩
theorem rule_7ae6a03363fe_33 (e) :
    evaluate check_7ae6a03363fe_33 e = .opposed ↔ Violated check_7ae6a03363fe_33 e :=
  conflict_iff _ _
example : tests check_7ae6a03363fe_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十五条（节选）　公共资源交易项目单位不得以不合理的条件限制或者排斥潜在竞争主体，不得对潜在竞争主体实行歧视待遇。
两项禁止
-/
def check_93f837e9c1b0_15 : Branch := ⟨.bb, "", "公共资源交易项目单位", "以不合理的条件限制或者排斥潜在竞争主体", "对潜在竞争主体实行歧视待遇"⟩
theorem rule_93f837e9c1b0_15 (e) :
    evaluate check_93f837e9c1b0_15 e = .opposed ↔ Violated check_93f837e9c1b0_15 e :=
  conflict_iff _ _
example : tests check_93f837e9c1b0_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十九条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_ade3587b5d82_29 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_ade3587b5d82_29 (e) :
    evaluate check_ade3587b5d82_29 e = .opposed ↔ Violated check_ade3587b5d82_29 e :=
  conflict_iff _ _
example : tests check_ade3587b5d82_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第六条（节选）　危险化学品运输从业人员应当严格按照危险化学品运输有关要求进行操作，不得违章作业。
义务与禁止
-/
def check_0af0aa08bbe7_6 : Branch := ⟨.db, "", "危险化学品运输从业人员", "严格按照危险化学品运输有关要求进行操作", "违章作业"⟩
theorem rule_0af0aa08bbe7_6 (e) :
    evaluate check_0af0aa08bbe7_6 e = .opposed ↔ Violated check_0af0aa08bbe7_6 e :=
  conflict_iff _ _
example : tests check_0af0aa08bbe7_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第八条（节选）　城乡供水工程竣工后，应当按照国家规定组织验收；
分句条件义务
-/
def check_076c07539ec0_8 : Branch := ⟨.d, "城乡供水工程竣工后", "", "按照国家规定组织验收", ""⟩
theorem rule_076c07539ec0_8 (e) :
    evaluate check_076c07539ec0_8 e = .opposed ↔ Violated check_076c07539ec0_8 e :=
  conflict_iff _ _
example : tests check_076c07539ec0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十八条（节选）　不符合大气污染防治标准或者要求的，不得生产、进口、销售或者使用。
分句条件禁止
-/
def check_2a5cc839d0b2_18 : Branch := ⟨.b, "不符合大气污染防治标准或者要求的", "", "生产、进口、销售或者使用", ""⟩
theorem rule_2a5cc839d0b2_18 (e) :
    evaluate check_2a5cc839d0b2_18 e = .opposed ↔ Violated check_2a5cc839d0b2_18 e :=
  conflict_iff _ _
example : tests check_2a5cc839d0b2_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十条（节选）　已建成的，应当按照市人民政府规定的期限改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源。
分句条件义务
-/
def check_2a5cc839d0b2_20 : Branch := ⟨.d, "已建成的", "", "按照市人民政府规定的期限改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源", ""⟩
theorem rule_2a5cc839d0b2_20 (e) :
    evaluate check_2a5cc839d0b2_20 e = .opposed ↔ Violated check_2a5cc839d0b2_20 e :=
  conflict_iff _ _
example : tests check_2a5cc839d0b2_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十九条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_2a5cc839d0b2_29 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_2a5cc839d0b2_29 (e) :
    evaluate check_2a5cc839d0b2_29 e = .opposed ↔ Violated check_2a5cc839d0b2_29 e :=
  conflict_iff _ _
example : tests check_2a5cc839d0b2_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第七条（节选）　生态环境主管部门、市场监督管理部门和其他负有散煤污染防治监督管理职责的部门接到举报的，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_e4025a4eb01d_7 : Branch := ⟨.d, "生态环境主管部门、市场监督管理部门和其他负有散煤污染防治监督管理职责的部门接到举报的", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_e4025a4eb01d_7 (e) :
    evaluate check_e4025a4eb01d_7 e = .opposed ↔ Violated check_e4025a4eb01d_7 e :=
  conflict_iff _ _
example : tests check_e4025a4eb01d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
