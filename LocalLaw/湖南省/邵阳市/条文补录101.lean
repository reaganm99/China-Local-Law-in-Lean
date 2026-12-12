import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文
第十一条　县（市、区）人民政府应当确定乡道及作为乡道管理的乡村公路两侧自边沟（截水沟、坡脚护坡道）外缘起不少于一米的范围为公路用地，自公路用地外缘起不少于五米的范围为建筑控制区，并向社会公告。
乡（镇）人民政府、街道办事处应当根据具体情况，确定村道及作为村道管理的乡村公路两侧自边沟（截水沟、坡脚护坡道）外缘起一般不少于一米的范围为公路保护用地，自公路保护用地外缘起一般不少于三米的范围为建筑控制区，并向村民公告。
除公路防护、养护需要的以外，禁止在乡村公路两侧的建筑控制区内修建建筑物和地面构筑物；需要在乡道建筑控制区内埋设管线、电缆等设施的，应当事先经县（市、区）人民政府交通运输主管部门批准。
数量下限 · 「不少于五米」
-/
def check_193bcf9ccfb6_11 := floorMet 5
theorem rule_193bcf9ccfb6_11 (actual : Nat) : check_193bcf9ccfb6_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_193bcf9ccfb6_11 4, check_193bcf9ccfb6_11 5, check_193bcf9ccfb6_11 6) = (false, true, true) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文
第十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_75fba41cc3e6_18 := moreThanHalf
theorem rule_75fba41cc3e6_18 (total yes : Nat) :
    check_75fba41cc3e6_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75fba41cc3e6_18 6 3, check_75fba41cc3e6_18 6 4, check_75fba41cc3e6_18 5 3, check_75fba41cc3e6_18 5 6, check_75fba41cc3e6_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文
第三十条　在市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改情况向社会公布，征求对法规草案的意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_75fba41cc3e6_30 := floorMet 30
theorem rule_75fba41cc3e6_30 (actual : Nat) : check_75fba41cc3e6_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_75fba41cc3e6_30 29, check_75fba41cc3e6_30 30, check_75fba41cc3e6_30 31) = (false, true, true) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文
第三十四条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_75fba41cc3e6_34 := moreThanHalf
theorem rule_75fba41cc3e6_34 (total yes : Nat) :
    check_75fba41cc3e6_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75fba41cc3e6_34 6 3, check_75fba41cc3e6_34 6 4, check_75fba41cc3e6_34 5 3, check_75fba41cc3e6_34 5 6, check_75fba41cc3e6_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文
第四条　市、县（市、区）人民政府应当根据本行政区域经济社会发展实际、生态环境状况以及水质、水量等水资源条件，统筹规划农村集中式饮用水水源地。饮用水水源地实行一源一策管理制度，纳入河湖长制管理范围。农村集中式饮用水水源地名录由县（市、区）人民政府公布，实行年度动态更新。
县（市、区）人民政府应当每年组织水行政、生态环境等主管部门对农村集中式饮用水水源地环境状况进行评估，对水源水质超标严重、难以完成达标整治、经净化消毒后仍超标的水源地，应当予以替换或者撤销，并采取开发新水源地、就近联网供水等办法，保证持续稳定安全供水。
县（市、区）人民政府应当因地制宜、分级分批推进农村集中式饮用水水源保护区、水源保护范围的划定和调整；依据农村集中式饮用水水源保护区划定和调整权限，提出划定和调整方案，报上级人民政府批准；按规定设立明确的地理界标和明显的警示标志。对尚未划定水源保护区的农村集中式饮用水水源地，乡（镇）人民政府、街道办事处应当根据实际需要，明确保护范围，并设定地理界标和警示标志。
生态环境主管部门应当定期对农村集中式饮用水水源地进行常规水质指标监测，每季度不少于一次，并将监测结果及时向社会公布。
乡（镇）人民政府、街道办事处应当建立健全农村集中式饮用水水源地管护机制，实行安全巡查制度，可以设立一定数量的护水员；督促和指导农村集中式饮用水水源地所在地村（居）民委员会制定水源保护公约。
数量下限 · 「不少于一次」
-/
def check_8f59b241da07_4 := floorMet 1
theorem rule_8f59b241da07_4 (actual : Nat) : check_8f59b241da07_4 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8f59b241da07_4 0, check_8f59b241da07_4 1, check_8f59b241da07_4 2) = (false, true, true) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文
第十一条　村庄规划编制，以编制单元为单位，合理预留不超过百分之五的建设用地机动指标，以供村民建房、农村公共公益设施、乡村文化旅游设施及农村新产业新业态等使用。
比例上限 · 「不超过百分之五」
-/
def check_d61771679628_11 := fractionMax 5 100
theorem rule_d61771679628_11 (total part : Nat) :
    check_d61771679628_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_d61771679628_11 100 4, check_d61771679628_11 100 5, check_d61771679628_11 100 6, check_d61771679628_11 0 0, check_d61771679628_11 100 101) =
    (true, true, false, false, false) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文
第十四条　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。村庄规划内容涉及村民小组的，还应当经村民小组会议讨论同意。村庄规划主要内容可以通过邮递、电话、传真、数据通讯等通讯方式发给村民或者村民代表征求意见。未能参加会议的村民或者村民代表通过上述通讯方式反馈具体意见的，视为到会。
村庄规划由乡镇人民政府报上一级人民政府批准，经批准的村庄规划应当自批准之日起一个月以内予以公告，公示期不得少于一个月。
数量下限 · 「不得少于一个月」
-/
def check_d61771679628_14 := floorMet 1
theorem rule_d61771679628_14 (actual : Nat) : check_d61771679628_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d61771679628_14 0, check_d61771679628_14 1, check_d61771679628_14 2) = (false, true, true) := by decide

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文
第十九条　邵水流域县级以上人民政府渔业主管部门每年应当科学组织、实施水生生物人工增殖放流。
鼓励单位及个人通过认购放流苗种、捐助资金、参加志愿者活动等多种途径和方式参与、开展水生生物增殖放流活动。单位及个人自行开展水生生物增殖放流活动的，应当提前十五日向当地县级以上人民政府渔业主管部门报告增殖放流的种类、数量、规格、时间和地点等事项，接受监督检查。
邵水流域县级以上人民政府应当组织相关主管部门加强邵水流域福寿螺、凤眼莲、水葫芦等外来有害物种入侵的监测、预警与防治。
提前量 · 「提前十五日」
-/
def check_324d4842daa0_19 := leadDifference 15
theorem rule_324d4842daa0_19 (actual : Nat) : check_324d4842daa0_19 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_324d4842daa0_19 14, check_324d4842daa0_19 15, check_324d4842daa0_19 16) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
