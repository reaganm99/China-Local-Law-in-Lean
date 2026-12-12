import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_125278d274f5_21 := moreThanHalf
theorem rule_125278d274f5_21 (total yes : Nat) :
    check_125278d274f5_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_125278d274f5_21 6 3, check_125278d274f5_21 6 4, check_125278d274f5_21 5 3, check_125278d274f5_21 5 6, check_125278d274f5_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第四十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
经主任会议决定，常务委员会全体会议可以对法规草案表决稿中个别意见分歧较大的重要条款单独表决。
单独表决的条款经常务委员会全体会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_125278d274f5_40 := moreThanHalf
theorem rule_125278d274f5_40 (total yes : Nat) :
    check_125278d274f5_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_125278d274f5_40 6 3, check_125278d274f5_40 6 4, check_125278d274f5_40 5 3, check_125278d274f5_40 5 6, check_125278d274f5_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第四十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
市人民代表大会常务委员会的法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_125278d274f5_48 := moreThanHalf
theorem rule_125278d274f5_48 (total yes : Nat) :
    check_125278d274f5_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_125278d274f5_48 6 3, check_125278d274f5_48 6 4, check_125278d274f5_48 5 3, check_125278d274f5_48 5 6, check_125278d274f5_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第十四条　城市规划区内新建建筑物退让城市绿线按照下列规定执行：
（一）退让自然遗产地、风景名胜区、森林公园、风景林地、湿地公园等不得少于20米；
（二）退让城市公园等不得少于10米。
退让凤凰山国家森林公园按照《遵义市凤凰山国家森林公园保护条例》有关规定执行。
数量下限 · 「不得少于20米」
-/
def check_1ee5a8e4eebe_14 := floorMet 20
theorem rule_1ee5a8e4eebe_14 (actual : Nat) : check_1ee5a8e4eebe_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_1ee5a8e4eebe_14 19, check_1ee5a8e4eebe_14 20, check_1ee5a8e4eebe_14 21) = (false, true, true) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十四条　更换城市主次干道行道树种的，由城市绿化行政主管部门按照下列程序进行：
（一）制定实施方案，实施方案应当明确更换树种的理由、对原有树种的处置方式等内容；
（二）组织专家论证会，对更换的必要性和可行性进行论证评估；
（三）采取听证会、公示等形式征求社会公众意见，公示期不得少于30日；
（四）提请市、县级人民政府常务会议审议通过，并报同级人民代表大会常务委员会备案。
规模性移植、砍伐城市公共绿地树木的，应当参照前款规定执行。
城市规划区内古树名木大树的保护和管理按照《贵州省古树名木大树保护条例》相关规定执行。
数量下限 · 「不得少于30日」
-/
def check_1ee5a8e4eebe_34 := floorMet 30
theorem rule_1ee5a8e4eebe_34 (actual : Nat) : check_1ee5a8e4eebe_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1ee5a8e4eebe_34 29, check_1ee5a8e4eebe_34 30, check_1ee5a8e4eebe_34 31) = (false, true, true) := by decide

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文
第三十七条　违反本条例第十一条第二款规定，擅自移动、拆除、损坏海龙屯保护标志或者界碑界桩的，由海龙屯管理机构予以警告、责令改正，并处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_8fba0bbacc4f_37 := ceilingMet 20000
theorem rule_8fba0bbacc4f_37 (actual : Nat) : check_8fba0bbacc4f_37 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_8fba0bbacc4f_37 19999, check_8fba0bbacc4f_37 20000, check_8fba0bbacc4f_37 20001) = (true, true, false) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第二十九条　对已经建成的违法建（构）筑物、责令停止建设即停止建设的违法建设或者已经实施查封的违法建设进行查处，应当按照下列程序实施：
（一）进行立案、调查取证，听取当事人的陈述、申辩，对违法情形进行区分或者认定：
1.对认定为尚可采取改正措施消除对规划实施影响的，书面责令其改正并告知城乡规划主管部门。对经过责令改正而逾期未改正，并能够拆除的，作出限期拆除决定；不能拆除的，依照本条例第三十三条规定处理；
2.对认定为无法采取改正措施消除对规划实施影响，并能够拆除的，作出限期拆除决定；不能拆除的，依照本条例第三十三条规定处理；
3.对超过许可期限未拆除的临时建（构）筑物，依法作出限期拆除决定。
（二）限期拆除决定书应当载明相关的事实、理由和依据以及逾期不履行拆除义务的法律后果，并告知当事人享有申请行政复议、提起行政诉讼的权利。限期拆除的期限不少于15个工作日；
（三）当事人逾期未自行拆除的，依照本条例第三十条规定处理。
数量下限 · 「不少于15个工作日」
-/
def check_a47651b214d0_29 := floorMet 15
theorem rule_a47651b214d0_29 (actual : Nat) : check_a47651b214d0_29 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a47651b214d0_29 14, check_a47651b214d0_29 15, check_a47651b214d0_29 16) = (false, true, true) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第三十条　对经责令限期拆除而逾期未自行拆除的违法建（构）筑物或者未完工违法建设进行强制拆除，应当按照下列程序实施：
（一）作出限期拆除决定的自然资源主管部门应当书面催告当事人履行义务，并告知其依法享有的陈述权、申辩权，当事人提出陈述、申辩的，应当充分听取当事人的意见；
（二）经催告后，当事人逾期仍不履行限期拆除决定，且无正当理由的，由自然资源主管部门报请县级以上人民政府依法作出强制执行决定，强制执行决定应当送达当事人并进行公告；
（三）强制执行决定书送达后，当事人在法定期限内不申请行政复议或者提起行政诉讼，又不自行拆除的，由县级以上人民政府责成相关部门强制拆除。当事人在法定期限内申请行政复议或者提起行政诉讼的，相关行政机关应当依法履行行政复议答复和行政应诉职责，并认真执行生效法律文书；
（四）强制拆除时，应当通知当事人到场。当事人拒不到场或者到场后拒不配合的，不影响强制拆除。强制拆除机关应当制作建筑物内物品清单，并对强制拆除的情况制作笔录、拍照和摄像，通知当地基层组织派员到场见证，也可以委托公证机构现场公证，通知供水、供电、燃气、通讯等企业予以协助；
（五）无法确定违法建设责任人的，自然资源主管部门应当在违法建设现场显著位置张贴公告，并在本地主要报刊或者门户网站发布公告，督促责任人依法接受处理。公告期不得少于60日。公告期限届满后仍无法确认违法建设责任人的，由自然资源主管部门报请县级以上人民政府依法作出强制执行决定；
（六）强制拆除后，强制拆除机关应当公告当事人认领违法建筑物内物品的期限、地点，在公告期限内无人认领的，由强制拆除机关依法处置。
数量下限 · 「不得少于60日」
-/
def check_a47651b214d0_30 := floorMet 60
theorem rule_a47651b214d0_30 (actual : Nat) : check_a47651b214d0_30 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_a47651b214d0_30 59, check_a47651b214d0_30 60, check_a47651b214d0_30 61) = (false, true, true) := by decide

end LocalLaw.Supplement
