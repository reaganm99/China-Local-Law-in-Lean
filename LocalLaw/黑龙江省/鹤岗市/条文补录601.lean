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

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十四条（节选）　市人民政府、专门委员会对所提出的年度立法项目进行调整的，应当提交书面报告，并向主任会议说明。
条件下的两项义务
-/
def check_b2cfa1cf6481_24 : Branch := ⟨.dd, "市人民政府、专门委员会对所提出的年度立法项目进行调整的", "", "提交书面报告", "向主任会议说明"⟩
theorem rule_b2cfa1cf6481_24 (e) :
    evaluate check_b2cfa1cf6481_24 e = .opposed ↔ Violated check_b2cfa1cf6481_24 e :=
  conflict_iff _ _
example : tests check_b2cfa1cf6481_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十八条（节选）　市人民政府有关部门在起草法规草案过程中，专门委员会、常务委员会法制工作机构应当了解法规起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_b2cfa1cf6481_28 : Branch := ⟨.dd, "市人民政府有关部门在起草法规草案过程中", "专门委员会、常务委员会法制工作机构", "了解法规起草情况", "参与调查研究和论证工作"⟩
theorem rule_b2cfa1cf6481_28 (e) :
    evaluate check_b2cfa1cf6481_28 e = .opposed ↔ Violated check_b2cfa1cf6481_28 e :=
  conflict_iff _ _
example : tests check_b2cfa1cf6481_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第六十条（节选）　地方性法规草案经常务委员会会议第一次审议后，常务委员会法制工作机构应当向省人民代表大会常务委员会法制工作机构及时通报情况，应当将法规正文及注释稿、立法参考资料报送省人民代表大会常务委员会法制工作机构征求意见。
条件下的两项义务
-/
def check_b2cfa1cf6481_60 : Branch := ⟨.dd, "地方性法规草案经常务委员会会议第一次审议后", "常务委员会法制工作机构", "向省人民代表大会常务委员会法制工作机构及时通报情况", "将法规正文及注释稿、立法参考资料报送省人民代表大会常务委员会法制工作机构征求意见"⟩
theorem rule_b2cfa1cf6481_60 (e) :
    evaluate check_b2cfa1cf6481_60 e = .opposed ↔ Violated check_b2cfa1cf6481_60 e :=
  conflict_iff _ _
example : tests check_b2cfa1cf6481_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第九条（节选）　临时用地期满后，应当恢复原状。
分句条件义务
-/
def check_2908e4d3bf54_9 : Branch := ⟨.d, "临时用地期满后", "", "恢复原状", ""⟩
theorem rule_2908e4d3bf54_9 (e) :
    evaluate check_2908e4d3bf54_9 e = .opposed ↔ Violated check_2908e4d3bf54_9 e :=
  conflict_iff _ _
example : tests check_2908e4d3bf54_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十二条（节选）　公园广场管理机构发现游人有违反公园广场内功能分区和环境噪声限值规定行为的，应当及时劝阻；
分句条件义务
-/
def check_2908e4d3bf54_22 : Branch := ⟨.d, "公园广场管理机构发现游人有违反公园广场内功能分区和环境噪声限值规定行为的", "", "及时劝阻", ""⟩
theorem rule_2908e4d3bf54_22 (e) :
    evaluate check_2908e4d3bf54_22 e = .opposed ↔ Violated check_2908e4d3bf54_22 e :=
  conflict_iff _ _
example : tests check_2908e4d3bf54_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十七条（节选）　需要改变城市、镇总体规划强制性内容的，应当按照程序先修改城市、镇总体规划。
分句条件义务
-/
def check_f83da281729f_17 : Branch := ⟨.d, "需要改变城市、镇总体规划强制性内容的", "", "按照程序先修改城市、镇总体规划", ""⟩
theorem rule_f83da281729f_17 (e) :
    evaluate check_f83da281729f_17 e = .opposed ↔ Violated check_f83da281729f_17 e :=
  conflict_iff _ _
example : tests check_f83da281729f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十条（节选）　使用国有土地的，应当由市、县城乡规划主管部门核发建设工程规划许可；
分句条件义务
-/
def check_f83da281729f_30 : Branch := ⟨.d, "使用国有土地的", "", "由市、县城乡规划主管部门核发建设工程规划许可", ""⟩
theorem rule_f83da281729f_30 (e) :
    evaluate check_f83da281729f_30 e = .opposed ↔ Violated check_f83da281729f_30 e :=
  conflict_iff _ _
example : tests check_f83da281729f_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十一条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划审批；
分句条件义务
-/
def check_f83da281729f_31 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划审批", ""⟩
theorem rule_f83da281729f_31 (e) :
    evaluate check_f83da281729f_31 e = .opposed ↔ Violated check_f83da281729f_31 e :=
  conflict_iff _ _
example : tests check_f83da281729f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十一条（节选）　未能及时修复需要临时停用城市公厕的，应当张贴维修公告。
分句条件义务
-/
def check_1f9db7944e8a_21 : Branch := ⟨.d, "未能及时修复需要临时停用城市公厕的", "", "张贴维修公告", ""⟩
theorem rule_1f9db7944e8a_21 (e) :
    evaluate check_1f9db7944e8a_21 e = .opposed ↔ Violated check_1f9db7944e8a_21 e :=
  conflict_iff _ _
example : tests check_1f9db7944e8a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第二十一条（节选）　主管部门应当对举报及时处理、反馈，不得泄露举报人信息。
义务与禁止
-/
def check_2c926536c027_21 : Branch := ⟨.db, "", "主管部门", "对举报及时处理、反馈", "泄露举报人信息"⟩
theorem rule_2c926536c027_21 (e) :
    evaluate check_2c926536c027_21 e = .opposed ↔ Violated check_2c926536c027_21 e :=
  conflict_iff _ _
example : tests check_2c926536c027_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十八条（节选）　已经围垦的，应当按照国家规定的防洪标准进行治理，有计划地退地还河。
分句条件义务
-/
def check_b1c99735ff53_28 : Branch := ⟨.d, "已经围垦的", "", "按照国家规定的防洪标准进行治理，有计划地退地还河", ""⟩
theorem rule_b1c99735ff53_28 (e) :
    evaluate check_b1c99735ff53_28 e = .opposed ↔ Violated check_b1c99735ff53_28 e :=
  conflict_iff _ _
example : tests check_b1c99735ff53_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十九条（节选）　监督检查时，检查人员不得妨碍被检查对象合法的生产经营活动；
分句条件禁止
-/
def check_b1c99735ff53_29 : Branch := ⟨.b, "监督检查时", "检查人员", "妨碍被检查对象合法的生产经营活动", ""⟩
theorem rule_b1c99735ff53_29 (e) :
    evaluate check_b1c99735ff53_29 e = .opposed ↔ Violated check_b1c99735ff53_29 e :=
  conflict_iff _ _
example : tests check_b1c99735ff53_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第十三条（节选）　确需关闭、闲置或者拆除的，应当经所在地有批准权的市容环境卫生行政主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_98797d239613_13 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经所在地有批准权的市容环境卫生行政主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_98797d239613_13 (e) :
    evaluate check_98797d239613_13 e = .opposed ↔ Violated check_98797d239613_13 e :=
  conflict_iff _ _
example : tests check_98797d239613_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第十一条（节选）　在饮用水水源二级保护区内从事旅游等活动的，应当按照《中华人民共和国生态环境法典》等法律、法规的规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_3fd96715f185_11 : Branch := ⟨.d, "在饮用水水源二级保护区内从事旅游等活动的", "", "按照《中华人民共和国生态环境法典》等法律、法规的规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_3fd96715f185_11 (e) :
    evaluate check_3fd96715f185_11 e = .opposed ↔ Violated check_3fd96715f185_11 e :=
  conflict_iff _ _
example : tests check_3fd96715f185_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
