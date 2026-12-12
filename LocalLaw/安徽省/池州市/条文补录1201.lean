import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十条（节选）　九华黄精生产经营主体应当如实记录和保存种植、采购、加工、贮存、运输、检验、销售、召回等信息，
如实提供
-/
def check_0d26eba84595_10 : Rule := ⟨.truthful, "九华黄精生产经营主体", "如实", "记录和保存种植、采购、加工、贮存、运输、检验、销售、召回等信息"⟩
theorem rule_0d26eba84595_10 (e : Evidence) :
    review check_0d26eba84595_10 e = .complete ↔ fulfilled check_0d26eba84595_10 e :=
  complete_iff check_0d26eba84595_10 e
example : tests check_0d26eba84595_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第二十条（节选）　对在九华黄精产业发展工作中做出突出贡献的单位和个人应当按照有关规定给予激励。
依指定依据办理
-/
def check_0d26eba84595_20 : Rule := ⟨.basis, "对在九华黄精产业发展工作中做出突出贡献的单位和个人", "按照有关规定", "给予激励"⟩
theorem rule_0d26eba84595_20 (e : Evidence) :
    review check_0d26eba84595_20 e = .complete ↔ fulfilled check_0d26eba84595_20 e :=
  complete_iff check_0d26eba84595_20 e
example : tests check_0d26eba84595_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四条（节选）　各开发区和风景区管委会应当按照有关规定做好物业管理工作。
依指定依据办理
-/
def check_d5f2004d02a6_4 : Rule := ⟨.basis, "各开发区和风景区管委会", "按照有关规定", "做好物业管理工作"⟩
theorem rule_d5f2004d02a6_4 (e : Evidence) :
    review check_d5f2004d02a6_4 e = .complete ↔ fulfilled check_d5f2004d02a6_4 e :=
  complete_iff check_d5f2004d02a6_4 e
example : tests check_d5f2004d02a6_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十一条（节选）　建设单位已经注销或者无法承担相应管理责任的，前期物业服务企业退出的九十日以前，应当书面告知业主、街道办事处或者乡镇人民政府。
书面方式
-/
def check_d5f2004d02a6_31 : Rule := ⟨.written, "建设单位已经注销或者无法承担相应管理责任的，前期物业服务企业退出的九十日以前，", "书面", "告知业主、街道办事处或者乡镇人民政府"⟩
theorem rule_d5f2004d02a6_31 (e : Evidence) :
    review check_d5f2004d02a6_31 e = .complete ↔ fulfilled check_d5f2004d02a6_31 e :=
  complete_iff check_d5f2004d02a6_31 e
example : tests check_d5f2004d02a6_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十八条（节选）　用水户应当按时足额缴纳水费，
按时办理
-/
def check_6ff258f3d1be_18 : Rule := ⟨.time, "用水户", "按时", "足额缴纳水费"⟩
theorem rule_6ff258f3d1be_18 (e : Evidence) :
    review check_6ff258f3d1be_18 e = .complete ↔ fulfilled check_6ff258f3d1be_18 e :=
  complete_iff check_6ff258f3d1be_18 e
example : tests check_6ff258f3d1be_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十二条（节选）　市、县、区人民政府和九华山风景区管委会应当定期组织开展古建筑普查、检查和评估等工作。
周期办理
-/
def check_d8df5b731ae0_12 : Rule := ⟨.period, "市、县、区人民政府和九华山风景区管委会", "定期", "组织开展古建筑普查、检查和评估等工作"⟩
theorem rule_d8df5b731ae0_12 (e : Evidence) :
    review check_d8df5b731ae0_12 e = .complete ↔ fulfilled check_d8df5b731ae0_12 e :=
  complete_iff check_d8df5b731ae0_12 e
example : tests check_d8df5b731ae0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二十三条（节选）　古建筑有损毁危险的，保护责任人应当立即采取必要措施对古建筑进行抢险加固，
立即办理
-/
def check_d8df5b731ae0_23 : Rule := ⟨.time, "古建筑有损毁危险的，保护责任人", "立即", "采取必要措施对古建筑进行抢险加固"⟩
theorem rule_d8df5b731ae0_23 (e : Evidence) :
    review check_d8df5b731ae0_23 e = .complete ↔ fulfilled check_d8df5b731ae0_23 e :=
  complete_iff check_d8df5b731ae0_23 e
example : tests check_d8df5b731ae0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十四条（节选）　城市管理行政主管部门应当会同相关行政管理部门建立健全城市管理信息共享机制。
会同办理
-/
def check_9ddf1a8e5ec8_44 : Rule := ⟨.joint, "城市管理行政主管部门", "会同相关行政管理部门", "建立健全城市管理信息共享机制"⟩
theorem rule_9ddf1a8e5ec8_44 (e : Evidence) :
    review check_9ddf1a8e5ec8_44 e = .complete ↔ fulfilled check_9ddf1a8e5ec8_44 e :=
  complete_iff check_9ddf1a8e5ec8_44 e
example : tests check_9ddf1a8e5ec8_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十六条（节选）　城市管理行政主管部门以及相关行政管理部门在行政执法过程中，当事人阻碍行政执法人员依法执行职务的，公安机关应当及时依法处理。
及时办理
-/
def check_9ddf1a8e5ec8_46 : Rule := ⟨.time, "城市管理行政主管部门以及相关行政管理部门在行政执法过程中，当事人阻碍行政执法人员依法执行职务的，公安机关", "及时", "依法处理"⟩
theorem rule_9ddf1a8e5ec8_46 (e : Evidence) :
    review check_9ddf1a8e5ec8_46 e = .complete ↔ fulfilled check_9ddf1a8e5ec8_46 e :=
  complete_iff check_9ddf1a8e5ec8_46 e
example : tests check_9ddf1a8e5ec8_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第九条（节选）　村、社区养老服务站点应当及时收集、转介服务需求，
及时办理
-/
def check_a25ae08e6792_9 : Rule := ⟨.time, "村、社区养老服务站点", "及时", "收集、转介服务需求"⟩
theorem rule_a25ae08e6792_9 (e : Evidence) :
    review check_a25ae08e6792_9 e = .complete ↔ fulfilled check_a25ae08e6792_9 e :=
  complete_iff check_a25ae08e6792_9 e
example : tests check_a25ae08e6792_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第十六条（节选）　有关单位或者个人应当及时清除虫害木、衰弱木、雪压木、风倒木、火烧木等，
及时办理
-/
def check_18ad8f5e61a1_16 : Rule := ⟨.time, "有关单位或者个人", "及时", "清除虫害木、衰弱木、雪压木、风倒木、火烧木等"⟩
theorem rule_18ad8f5e61a1_16 (e : Evidence) :
    review check_18ad8f5e61a1_16 e = .complete ↔ fulfilled check_18ad8f5e61a1_16 e :=
  complete_iff check_18ad8f5e61a1_16 e
example : tests check_18ad8f5e61a1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
