import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十五条（节选）　万峰湖保护范围内的畜禽养殖场、养殖小区、养殖专业户应当按照有关规定做好养殖污染防治和畜禽养殖废弃物的资源化利用或者无害化处理。
依指定依据办理
-/
def check_4495c8815c41_15 : Rule := ⟨.basis, "万峰湖保护范围内的畜禽养殖场、养殖小区、养殖专业户", "按照有关规定", "做好养殖污染防治和畜禽养殖废弃物的资源化利用或者无害化处理"⟩
theorem rule_4495c8815c41_15 (e : Evidence) :
    review check_4495c8815c41_15 e = .complete ↔ fulfilled check_4495c8815c41_15 e :=
  complete_iff check_4495c8815c41_15 e
example : tests check_4495c8815c41_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十三条（节选）　疑似严重精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在单位、公安部门应当立即采取措施予以制止，
立即办理
-/
def check_4941c8b91a10_13 : Rule := ⟨.time, "疑似严重精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在单位、公安部门", "立即", "采取措施予以制止"⟩
theorem rule_4941c8b91a10_13 (e : Evidence) :
    review check_4941c8b91a10_13 e = .complete ↔ fulfilled check_4941c8b91a10_13 e :=
  complete_iff check_4941c8b91a10_13 e
example : tests check_4941c8b91a10_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六条（节选）　在国家和省制定相应的法律、行政法规、省地方性法规后，市的地方性法规与法律、行政法规、省地方性法规规定相抵触的，应当及时进行修改或者废止。
及时办理
-/
def check_79d7e9ae22cb_6 : Rule := ⟨.time, "在国家和省制定相应的法律、行政法规、省地方性法规后，市的地方性法规与法律、行政法规、省地方性法规规定相抵触的，", "及时", "进行修改或者废止"⟩
theorem rule_79d7e9ae22cb_6 (e : Evidence) :
    review check_79d7e9ae22cb_6 e = .complete ↔ fulfilled check_79d7e9ae22cb_6 e :=
  complete_iff check_79d7e9ae22cb_6 e
example : tests check_79d7e9ae22cb_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十二条（节选）　地方性法规施行后上位法出台、修改或者废止的，实施部门应当及时进行检查，
及时办理
-/
def check_79d7e9ae22cb_72 : Rule := ⟨.time, "地方性法规施行后上位法出台、修改或者废止的，实施部门", "及时", "进行检查"⟩
theorem rule_79d7e9ae22cb_72 (e : Evidence) :
    review check_79d7e9ae22cb_72 e = .complete ↔ fulfilled check_79d7e9ae22cb_72 e :=
  complete_iff check_79d7e9ae22cb_72 e
example : tests check_79d7e9ae22cb_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十七条（节选）　监理单位发现转包、违法分包及挂靠等违法行为，应当及时向住房城乡建设行政主管部门报告。
及时办理
-/
def check_cb872867fa85_17 : Rule := ⟨.time, "监理单位发现转包、违法分包及挂靠等违法行为，", "及时", "向住房城乡建设行政主管部门报告"⟩
theorem rule_cb872867fa85_17 (e : Evidence) :
    review check_cb872867fa85_17 e = .complete ↔ fulfilled check_cb872867fa85_17 e :=
  complete_iff check_cb872867fa85_17 e
example : tests check_cb872867fa85_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十四条（节选）　水行政主管部门应当会同交通运输主管部门制定堤身和堤顶公路的管理和维护办法。
会同办理
-/
def check_619024c77c1d_24 : Rule := ⟨.joint, "水行政主管部门", "会同交通运输主管部门", "制定堤身和堤顶公路的管理和维护办法"⟩
theorem rule_619024c77c1d_24 (e : Evidence) :
    review check_619024c77c1d_24 e = .complete ↔ fulfilled check_619024c77c1d_24 e :=
  complete_iff check_619024c77c1d_24 e
example : tests check_619024c77c1d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十条（节选）　市、县（市、区）文化和旅游（文物）等部门以及乡（镇）人民政府、街道办事处应当及时采取必要保护措施，
及时办理
-/
def check_aa0101900a5b_20 : Rule := ⟨.time, "市、县（市、区）文化和旅游（文物）等部门以及乡（镇）人民政府、街道办事处", "及时", "采取必要保护措施"⟩
theorem rule_aa0101900a5b_20 (e : Evidence) :
    review check_aa0101900a5b_20 e = .complete ↔ fulfilled check_aa0101900a5b_20 e :=
  complete_iff check_aa0101900a5b_20 e
example : tests check_aa0101900a5b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第九条（节选）　集中式饮用水水源保护区内的各级河（湖）长，应当按照有关规定组织领导集中式饮用水水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复等工作。
依指定依据办理
-/
def check_d30f74bd1776_9 : Rule := ⟨.basis, "集中式饮用水水源保护区内的各级河（湖）长，", "按照有关规定", "组织领导集中式饮用水水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复等工作"⟩
theorem rule_d30f74bd1776_9 (e : Evidence) :
    review check_d30f74bd1776_9 e = .complete ↔ fulfilled check_d30f74bd1776_9 e :=
  complete_iff check_d30f74bd1776_9 e
example : tests check_d30f74bd1776_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
