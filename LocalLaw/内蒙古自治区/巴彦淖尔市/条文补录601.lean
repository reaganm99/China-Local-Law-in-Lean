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

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十五条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_d40e41838301_15 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_d40e41838301_15 (e) :
    evaluate check_d40e41838301_15 e = .opposed ↔ Violated check_d40e41838301_15 e :=
  conflict_iff _ _
example : tests check_d40e41838301_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_d40e41838301_26 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_d40e41838301_26 (e) :
    evaluate check_d40e41838301_26 e = .opposed ↔ Violated check_d40e41838301_26 e :=
  conflict_iff _ _
example : tests check_d40e41838301_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十条（节选）　农药经营者不得向未取得农药生产许可证的农药企业或者未取得农药经营许可证的其他农药经营者采购农药，不得向未取得农药经营许可证的其他农药经营者分销农药。
两项禁止
-/
def check_96e963d41a3b_10 : Branch := ⟨.bb, "", "农药经营者", "向未取得农药生产许可证的农药企业或者未取得农药经营许可证的其他农药经营者采购农药", "向未取得农药经营许可证的其他农药经营者分销农药"⟩
theorem rule_96e963d41a3b_10 (e) :
    evaluate check_96e963d41a3b_10 e = .opposed ↔ Violated check_96e963d41a3b_10 e :=
  conflict_iff _ _
example : tests check_96e963d41a3b_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第四十一条（节选）　农药生产者、经营者、使用者违反法律法规规定倾倒、堆放、丢弃、遗撒、填埋、焚烧农药及其包装废弃物造成环境污染、生态破坏的，应当依法承担消除污染、修复受损生态环境的责任；
分句条件义务
-/
def check_96e963d41a3b_41 : Branch := ⟨.d, "农药生产者、经营者、使用者违反法律法规规定倾倒、堆放、丢弃、遗撒、填埋、焚烧农药及其包装废弃物造成环境污染、生态破坏的", "", "依法承担消除污染、修复受损生态环境的责任", ""⟩
theorem rule_96e963d41a3b_41 (e) :
    evaluate check_96e963d41a3b_41 e = .opposed ↔ Violated check_96e963d41a3b_41 e :=
  conflict_iff _ _
example : tests check_96e963d41a3b_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十二条（节选）　养犬人放弃饲养犬只且无法自行安置的，应当将犬只送至犬只收容中心，并到养犬登记服务机构办理注销登记。
条件下的两项义务
-/
def check_dd0c30e2b8cb_12 : Branch := ⟨.dd, "养犬人放弃饲养犬只且无法自行安置的", "", "将犬只送至犬只收容中心", "到养犬登记服务机构办理注销登记"⟩
theorem rule_dd0c30e2b8cb_12 (e) :
    evaluate check_dd0c30e2b8cb_12 e = .opposed ↔ Violated check_dd0c30e2b8cb_12 e :=
  conflict_iff _ _
example : tests check_dd0c30e2b8cb_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十九条（节选）　道路两侧的建筑物前需要分界的，应当选用符合城市容貌标准的栅栏、绿篱、花坛、草坪等方式处理，并保持整洁、完好。
条件下的两项义务
-/
def check_08783636acd4_19 : Branch := ⟨.dd, "道路两侧的建筑物前需要分界的", "", "选用符合城市容貌标准的栅栏、绿篱、花坛、草坪等方式处理", "保持整洁、完好"⟩
theorem rule_08783636acd4_19 (e) :
    evaluate check_08783636acd4_19 e = .opposed ↔ Violated check_08783636acd4_19 e :=
  conflict_iff _ _
example : tests check_08783636acd4_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二十九条（节选）　公共厕所、生活垃圾转运站等环境卫生设施竣工验收合格后，建设单位应当移交卫生健康部门进行管理，并办理移交手续。
条件下的两项义务
-/
def check_08783636acd4_29 : Branch := ⟨.dd, "公共厕所、生活垃圾转运站等环境卫生设施竣工验收合格后", "建设单位", "移交卫生健康部门进行管理", "办理移交手续"⟩
theorem rule_08783636acd4_29 (e) :
    evaluate check_08783636acd4_29 e = .opposed ↔ Violated check_08783636acd4_29 e :=
  conflict_iff _ _
example : tests check_08783636acd4_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十九条（节选）　在饮用水水源二级保护区内从事网箱养殖、坑塘养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水源、水体。
分句条件义务
-/
def check_53f7e8d3f7b3_19 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、坑塘养殖、旅游等活动的", "", "按照规定采取有效措施，防止污染饮用水水源、水体", ""⟩
theorem rule_53f7e8d3f7b3_19 (e) :
    evaluate check_53f7e8d3f7b3_19 e = .opposed ↔ Violated check_53f7e8d3f7b3_19 e :=
  conflict_iff _ _
example : tests check_53f7e8d3f7b3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三十一条（节选）　对实名举报的，应当反馈处理结果；
分句条件义务
-/
def check_53f7e8d3f7b3_31 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果", ""⟩
theorem rule_53f7e8d3f7b3_31 (e) :
    evaluate check_53f7e8d3f7b3_31 e = .opposed ↔ Violated check_53f7e8d3f7b3_31 e :=
  conflict_iff _ _
example : tests check_53f7e8d3f7b3_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
