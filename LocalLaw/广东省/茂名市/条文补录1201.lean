import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十四条（节选）　市、化州市农业农村主管部门应当会同市场监督管理主管部门加强化橘红加工的技术指导，
会同办理
-/
def check_b07f33457eb2_24 : Rule := ⟨.joint, "市、化州市农业农村主管部门", "会同市场监督管理主管部门", "加强化橘红加工的技术指导"⟩
theorem rule_b07f33457eb2_24 (e : Evidence) :
    review check_b07f33457eb2_24 e = .complete ↔ fulfilled check_b07f33457eb2_24 e :=
  complete_iff check_b07f33457eb2_24 e
example : tests check_b07f33457eb2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十六条（节选）　市、化州市人民政府商务主管部门应当会同农业农村、市场监督管理等主管部门加强化橘红仓储物流的管理和指导工作。
会同办理
-/
def check_b07f33457eb2_26 : Rule := ⟨.joint, "市、化州市人民政府商务主管部门", "会同农业农村、市场监督管理等主管部门", "加强化橘红仓储物流的管理和指导工作"⟩
theorem rule_b07f33457eb2_26 (e : Evidence) :
    review check_b07f33457eb2_26 e = .complete ↔ fulfilled check_b07f33457eb2_26 e :=
  complete_iff check_b07f33457eb2_26 e
example : tests check_b07f33457eb2_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十三条（节选）　化橘红生产经营者应当如实标明产品的产地，
如实提供
-/
def check_b07f33457eb2_43 : Rule := ⟨.truthful, "化橘红生产经营者", "如实", "标明产品的产地"⟩
theorem rule_b07f33457eb2_43 (e : Evidence) :
    review check_b07f33457eb2_43 e = .complete ↔ fulfilled check_b07f33457eb2_43 e :=
  complete_iff check_b07f33457eb2_43 e
example : tests check_b07f33457eb2_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第十七条（节选）　危险化学品道路运输企业或者单位的专用车辆应当每年审验合格。
逐年办理
-/
def check_b4388f7cdf3e_17 : Rule := ⟨.period, "危险化学品道路运输企业或者单位的专用车辆", "每年", "审验合格"⟩
theorem rule_b4388f7cdf3e_17 (e : Evidence) :
    review check_b4388f7cdf3e_17 e = .complete ↔ fulfilled check_b4388f7cdf3e_17 e :=
  complete_iff check_b4388f7cdf3e_17 e
example : tests check_b4388f7cdf3e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第三十八条（节选）　发生危险化学品道路运输事故，所在地县级以上人民政府应当立即组织应急管理、交通运输、公安、生态环境、卫生健康、市场监管等有关部门和消防救援机构，
立即办理
-/
def check_b4388f7cdf3e_38 : Rule := ⟨.time, "发生危险化学品道路运输事故，所在地县级以上人民政府", "立即", "组织应急管理、交通运输、公安、生态环境、卫生健康、市场监管等有关部门和消防救援机构"⟩
theorem rule_b4388f7cdf3e_38 (e : Evidence) :
    review check_b4388f7cdf3e_38 e = .complete ↔ fulfilled check_b4388f7cdf3e_38 e :=
  complete_iff check_b4388f7cdf3e_38 e
example : tests check_b4388f7cdf3e_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第十七条（节选）　日常养护责任主体发生变化的，原日常养护责任主体应当及时报告古荔枝树主管部门并办理日常养护责任主体变更手续。
及时办理
-/
def check_d84363101a41_17 : Rule := ⟨.time, "日常养护责任主体发生变化的，原日常养护责任主体", "及时", "报告古荔枝树主管部门并办理日常养护责任主体变更手续"⟩
theorem rule_d84363101a41_17 (e : Evidence) :
    review check_d84363101a41_17 e = .complete ↔ fulfilled check_d84363101a41_17 e :=
  complete_iff check_d84363101a41_17 e
example : tests check_d84363101a41_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十二条（节选）　遭受风灾、水灾、坍塌等自然灾害，古荔枝树发生或者有可能发生坠枝、折断、倾倒的，日常养护责任主体应当及时报告古荔枝树主管部门。
及时办理
-/
def check_d84363101a41_32 : Rule := ⟨.time, "遭受风灾、水灾、坍塌等自然灾害，古荔枝树发生或者有可能发生坠枝、折断、倾倒的，日常养护责任主体", "及时", "报告古荔枝树主管部门"⟩
theorem rule_d84363101a41_32 (e : Evidence) :
    review check_d84363101a41_32 e = .complete ↔ fulfilled check_d84363101a41_32 e :=
  complete_iff check_d84363101a41_32 e
example : tests check_d84363101a41_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十二条（节选）　经批准挖掘道路的工程竣工后，应当及时清理现场，
及时办理
-/
def check_7b314c82ae9d_22 : Rule := ⟨.time, "经批准挖掘道路的工程竣工后，", "及时", "清理现场"⟩
theorem rule_7b314c82ae9d_22 (e : Evidence) :
    review check_7b314c82ae9d_22 e = .complete ↔ fulfilled check_7b314c82ae9d_22 e :=
  complete_iff check_7b314c82ae9d_22 e
example : tests check_7b314c82ae9d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第八条（节选）　对列入名录的新业态经营场所，行业主管部门应当会同消防救援机构根据行业管理的特点制定管理规范，
会同办理
-/
def check_070dc95d1ae0_8 : Rule := ⟨.joint, "对列入名录的新业态经营场所，行业主管部门", "会同消防救援机构", "根据行业管理的特点制定管理规范"⟩
theorem rule_070dc95d1ae0_8 (e : Evidence) :
    review check_070dc95d1ae0_8 e = .complete ↔ fulfilled check_070dc95d1ae0_8 e :=
  complete_iff check_070dc95d1ae0_8 e
example : tests check_070dc95d1ae0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十六条（节选）　市、区（县级市）人民政府住房和城乡建设主管部门应当免费向镇人民政府提供具有地方特色和乡村特色的农房设计通用图集、施工合同示范文本，
免费办理
-/
def check_666a5303770d_26 : Rule := ⟨.free, "市、区（县级市）人民政府住房和城乡建设主管部门", "免费", "向镇人民政府提供具有地方特色和乡村特色的农房设计通用图集、施工合同示范文本"⟩
theorem rule_666a5303770d_26 (e : Evidence) :
    review check_666a5303770d_26 e = .complete ↔ fulfilled check_666a5303770d_26 e :=
  complete_iff check_666a5303770d_26 e
example : tests check_666a5303770d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第三十六条（节选）　气象灾害的威胁和危害得到控制或者消除后，市、区（县级市）人民政府及有关部门应当及时调整气象灾害应急响应级别或者终止应急响应、解除采取的有关措施，
及时办理
-/
def check_ed55f0012df8_36 : Rule := ⟨.time, "气象灾害的威胁和危害得到控制或者消除后，市、区（县级市）人民政府及有关部门", "及时", "调整气象灾害应急响应级别或者终止应急响应、解除采取的有关措施"⟩
theorem rule_ed55f0012df8_36 (e : Evidence) :
    review check_ed55f0012df8_36 e = .complete ↔ fulfilled check_ed55f0012df8_36 e :=
  complete_iff check_ed55f0012df8_36 e
example : tests check_ed55f0012df8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第八条（节选）　市、县级市住房城乡建设主管部门应当会同城市管理和综合执法、农业农村主管部门根据国民经济和社会发展总体规划、国土空间规划、省生活垃圾处理专项规划，
会同办理
-/
def check_c7d9b1925f80_8 : Rule := ⟨.joint, "市、县级市住房城乡建设主管部门", "会同城市管理和综合执法、农业农村主管部门", "根据国民经济和社会发展总体规划、国土空间规划、省生活垃圾处理专项规划"⟩
theorem rule_c7d9b1925f80_8 (e : Evidence) :
    review check_c7d9b1925f80_8 e = .complete ↔ fulfilled check_c7d9b1925f80_8 e :=
  complete_iff check_c7d9b1925f80_8 e
example : tests check_c7d9b1925f80_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十七条（节选）　年例等产生厨余垃圾较多的重大节日，所在镇人民政府、街道办事处应当及时转运厨余垃圾。
及时办理
-/
def check_c7d9b1925f80_27 : Rule := ⟨.time, "年例等产生厨余垃圾较多的重大节日，所在镇人民政府、街道办事处", "及时", "转运厨余垃圾"⟩
theorem rule_c7d9b1925f80_27 (e : Evidence) :
    review check_c7d9b1925f80_27 e = .complete ↔ fulfilled check_c7d9b1925f80_27 e :=
  complete_iff check_c7d9b1925f80_27 e
example : tests check_c7d9b1925f80_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第三十一条（节选）　区（县级市）农业农村、林业主管部门应当会同生态环境、自然资源主管部门对还田利用、规模化养殖的农用地进行重点监测，
会同办理
-/
def check_4f70fd66c3ac_31 : Rule := ⟨.joint, "区（县级市）农业农村、林业主管部门", "会同生态环境、自然资源主管部门", "对还田利用、规模化养殖的农用地进行重点监测"⟩
theorem rule_4f70fd66c3ac_31 (e : Evidence) :
    review check_4f70fd66c3ac_31 e = .complete ↔ fulfilled check_4f70fd66c3ac_31 e :=
  complete_iff check_4f70fd66c3ac_31 e
example : tests check_4f70fd66c3ac_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第十三条（节选）　工程竣工后应当及时清理场地、恢复周边植被。
及时办理
-/
def check_1bec510dfbeb_13 : Rule := ⟨.time, "工程竣工后", "及时", "清理场地、恢复周边植被"⟩
theorem rule_1bec510dfbeb_13 (e : Evidence) :
    review check_1bec510dfbeb_13 e = .complete ↔ fulfilled check_1bec510dfbeb_13 e :=
  complete_iff check_1bec510dfbeb_13 e
example : tests check_1bec510dfbeb_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十条（节选）　生态环境等有关部门应当向社会公布举报电话、通讯地址等，
社会公开
-/
def check_a7ad57ee3bcb_10 : Rule := ⟨.publicNotice, "生态环境等有关部门", "向社会", "公布举报电话、通讯地址等"⟩
theorem rule_a7ad57ee3bcb_10 (e : Evidence) :
    review check_a7ad57ee3bcb_10 e = .complete ↔ fulfilled check_a7ad57ee3bcb_10 e :=
  complete_iff check_a7ad57ee3bcb_10 e
example : tests check_a7ad57ee3bcb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
