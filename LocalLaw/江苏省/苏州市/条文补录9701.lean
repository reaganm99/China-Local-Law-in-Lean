import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第九条（节选）　在执法检查前，执法检查组组成人员应当学习有关法律、法规和政策，收集有关资料。
应为事项正反记录核对
-/
def check_b3983d5759e7_9 : Rule :=
  ⟨"在执法检查前，执法检查组组成人员", .duty, "学习有关法律、法规和政策，收集有关资料"⟩
theorem rule_b3983d5759e7_9 (e : Evidence) :
    (review check_b3983d5759e7_9 e = present check_b3983d5759e7_9.mode ↔ eligible check_b3983d5759e7_9 e ∧
      e.confirms check_b3983d5759e7_9.conduct = .yes ∧ e.refutes check_b3983d5759e7_9.conduct = .no) ∧
    (review check_b3983d5759e7_9 e = absent check_b3983d5759e7_9.mode ↔ eligible check_b3983d5759e7_9 e ∧
      e.confirms check_b3983d5759e7_9.conduct = .no ∧ e.refutes check_b3983d5759e7_9.conduct = .yes) ∧
    (review check_b3983d5759e7_9 e = .conflict ↔ eligible check_b3983d5759e7_9 e ∧
      e.confirms check_b3983d5759e7_9.conduct = .yes ∧ e.refutes check_b3983d5759e7_9.conduct = .yes) :=
  outcomes check_b3983d5759e7_9 e
example : tests check_b3983d5759e7_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十二条（节选）　建设单位应当对共用部位、共用设施设备单独配置水、电等计量器具。
应为事项正反记录核对
-/
def check_fe2ad679a073_52 : Rule :=
  ⟨"建设单位", .duty, "对共用部位、共用设施设备单独配置水、电等计量器具"⟩
theorem rule_fe2ad679a073_52 (e : Evidence) :
    (review check_fe2ad679a073_52 e = present check_fe2ad679a073_52.mode ↔ eligible check_fe2ad679a073_52 e ∧
      e.confirms check_fe2ad679a073_52.conduct = .yes ∧ e.refutes check_fe2ad679a073_52.conduct = .no) ∧
    (review check_fe2ad679a073_52 e = absent check_fe2ad679a073_52.mode ↔ eligible check_fe2ad679a073_52 e ∧
      e.confirms check_fe2ad679a073_52.conduct = .no ∧ e.refutes check_fe2ad679a073_52.conduct = .yes) ∧
    (review check_fe2ad679a073_52 e = .conflict ↔ eligible check_fe2ad679a073_52 e ∧
      e.confirms check_fe2ad679a073_52.conduct = .yes ∧ e.refutes check_fe2ad679a073_52.conduct = .yes) :=
  outcomes check_fe2ad679a073_52 e
example : tests check_fe2ad679a073_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十八条（节选）　经营者应当依法或者依约定发布公益广告。
应为事项正反记录核对
-/
def check_b348a4d7de94_48 : Rule :=
  ⟨"经营者", .duty, "依法或者依约定发布公益广告"⟩
theorem rule_b348a4d7de94_48 (e : Evidence) :
    (review check_b348a4d7de94_48 e = present check_b348a4d7de94_48.mode ↔ eligible check_b348a4d7de94_48 e ∧
      e.confirms check_b348a4d7de94_48.conduct = .yes ∧ e.refutes check_b348a4d7de94_48.conduct = .no) ∧
    (review check_b348a4d7de94_48 e = absent check_b348a4d7de94_48.mode ↔ eligible check_b348a4d7de94_48 e ∧
      e.confirms check_b348a4d7de94_48.conduct = .no ∧ e.refutes check_b348a4d7de94_48.conduct = .yes) ∧
    (review check_b348a4d7de94_48 e = .conflict ↔ eligible check_b348a4d7de94_48 e ∧
      e.confirms check_b348a4d7de94_48.conduct = .yes ∧ e.refutes check_b348a4d7de94_48.conduct = .yes) :=
  outcomes check_b348a4d7de94_48 e
example : tests check_b348a4d7de94_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十九条（节选）　经营者应当结合岗位劳动强度和技术等级，建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法为从业人员办理社会保险，保障从业人员休息休假的权利，落实有关劳动保护法律、法规与政策。
应为事项正反记录核对
-/
def check_b348a4d7de94_49 : Rule :=
  ⟨"经营者", .duty, "结合岗位劳动强度和技术等级，建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法为从业人员办理社会保险，保障从业人员休息休假的权利，落实有关劳动保护法律、法规与政策"⟩
theorem rule_b348a4d7de94_49 (e : Evidence) :
    (review check_b348a4d7de94_49 e = present check_b348a4d7de94_49.mode ↔ eligible check_b348a4d7de94_49 e ∧
      e.confirms check_b348a4d7de94_49.conduct = .yes ∧ e.refutes check_b348a4d7de94_49.conduct = .no) ∧
    (review check_b348a4d7de94_49 e = absent check_b348a4d7de94_49.mode ↔ eligible check_b348a4d7de94_49 e ∧
      e.confirms check_b348a4d7de94_49.conduct = .no ∧ e.refutes check_b348a4d7de94_49.conduct = .yes) ∧
    (review check_b348a4d7de94_49 e = .conflict ↔ eligible check_b348a4d7de94_49 e ∧
      e.confirms check_b348a4d7de94_49.conduct = .yes ∧ e.refutes check_b348a4d7de94_49.conduct = .yes) :=
  outcomes check_b348a4d7de94_49 e
example : tests check_b348a4d7de94_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十一条（节选）　携带犬只乘坐出租车、人力三轮车的，应当征得司驾人员的同意。
应为事项正反记录核对
-/
def check_62377885dc7e_21 : Rule :=
  ⟨"携带犬只乘坐出租车、人力三轮车的，", .duty, "征得司驾人员的同意"⟩
theorem rule_62377885dc7e_21 (e : Evidence) :
    (review check_62377885dc7e_21 e = present check_62377885dc7e_21.mode ↔ eligible check_62377885dc7e_21 e ∧
      e.confirms check_62377885dc7e_21.conduct = .yes ∧ e.refutes check_62377885dc7e_21.conduct = .no) ∧
    (review check_62377885dc7e_21 e = absent check_62377885dc7e_21.mode ↔ eligible check_62377885dc7e_21 e ∧
      e.confirms check_62377885dc7e_21.conduct = .no ∧ e.refutes check_62377885dc7e_21.conduct = .yes) ∧
    (review check_62377885dc7e_21 e = .conflict ↔ eligible check_62377885dc7e_21 e ∧
      e.confirms check_62377885dc7e_21.conduct = .yes ∧ e.refutes check_62377885dc7e_21.conduct = .yes) :=
  outcomes check_62377885dc7e_21 e
example : tests check_62377885dc7e_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十一条（节选）　船舶、浮动设施上从事临水作业的人员应当穿着救生衣。
应为事项正反记录核对
-/
def check_633b3e8c3d07_11 : Rule :=
  ⟨"船舶、浮动设施上从事临水作业的人员", .duty, "穿着救生衣"⟩
theorem rule_633b3e8c3d07_11 (e : Evidence) :
    (review check_633b3e8c3d07_11 e = present check_633b3e8c3d07_11.mode ↔ eligible check_633b3e8c3d07_11 e ∧
      e.confirms check_633b3e8c3d07_11.conduct = .yes ∧ e.refutes check_633b3e8c3d07_11.conduct = .no) ∧
    (review check_633b3e8c3d07_11 e = absent check_633b3e8c3d07_11.mode ↔ eligible check_633b3e8c3d07_11 e ∧
      e.confirms check_633b3e8c3d07_11.conduct = .no ∧ e.refutes check_633b3e8c3d07_11.conduct = .yes) ∧
    (review check_633b3e8c3d07_11 e = .conflict ↔ eligible check_633b3e8c3d07_11 e ∧
      e.confirms check_633b3e8c3d07_11.conduct = .yes ∧ e.refutes check_633b3e8c3d07_11.conduct = .yes) :=
  outcomes check_633b3e8c3d07_11 e
example : tests check_633b3e8c3d07_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六条（节选）　立法应当从实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_7b2fa61a8f39_6 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_7b2fa61a8f39_6 (e : Evidence) :
    (review check_7b2fa61a8f39_6 e = present check_7b2fa61a8f39_6.mode ↔ eligible check_7b2fa61a8f39_6 e ∧
      e.confirms check_7b2fa61a8f39_6.conduct = .yes ∧ e.refutes check_7b2fa61a8f39_6.conduct = .no) ∧
    (review check_7b2fa61a8f39_6 e = absent check_7b2fa61a8f39_6.mode ↔ eligible check_7b2fa61a8f39_6 e ∧
      e.confirms check_7b2fa61a8f39_6.conduct = .no ∧ e.refutes check_7b2fa61a8f39_6.conduct = .yes) ∧
    (review check_7b2fa61a8f39_6 e = .conflict ↔ eligible check_7b2fa61a8f39_6 e ∧
      e.confirms check_7b2fa61a8f39_6.conduct = .yes ∧ e.refutes check_7b2fa61a8f39_6.conduct = .yes) :=
  outcomes check_7b2fa61a8f39_6 e
example : tests check_7b2fa61a8f39_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第九条（节选）　因特殊情况确需使用的，应当遵守国家和省有关规定。
应为事项正反记录核对
-/
def check_6990b51241d3_9 : Rule :=
  ⟨"因特殊情况确需使用的，", .duty, "遵守国家和省有关规定"⟩
theorem rule_6990b51241d3_9 (e : Evidence) :
    (review check_6990b51241d3_9 e = present check_6990b51241d3_9.mode ↔ eligible check_6990b51241d3_9 e ∧
      e.confirms check_6990b51241d3_9.conduct = .yes ∧ e.refutes check_6990b51241d3_9.conduct = .no) ∧
    (review check_6990b51241d3_9 e = absent check_6990b51241d3_9.mode ↔ eligible check_6990b51241d3_9 e ∧
      e.confirms check_6990b51241d3_9.conduct = .no ∧ e.refutes check_6990b51241d3_9.conduct = .yes) ∧
    (review check_6990b51241d3_9 e = .conflict ↔ eligible check_6990b51241d3_9 e ∧
      e.confirms check_6990b51241d3_9.conduct = .yes ∧ e.refutes check_6990b51241d3_9.conduct = .yes) :=
  outcomes check_6990b51241d3_9 e
example : tests check_6990b51241d3_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十六条（节选）　镇人民政府、街道办事处应当按照统一、规范、便民等原则，根据居民实际需求，在繁华路段、人口密集区域等重点地区设置公共信息栏，供单位和个人免费发布信息，并负责日常管理和保洁。
应为事项正反记录核对
-/
def check_de15729894bf_16 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "按照统一、规范、便民等原则，根据居民实际需求，在繁华路段、人口密集区域等重点地区设置公共信息栏，供单位和个人免费发布信息，并负责日常管理和保洁"⟩
theorem rule_de15729894bf_16 (e : Evidence) :
    (review check_de15729894bf_16 e = present check_de15729894bf_16.mode ↔ eligible check_de15729894bf_16 e ∧
      e.confirms check_de15729894bf_16.conduct = .yes ∧ e.refutes check_de15729894bf_16.conduct = .no) ∧
    (review check_de15729894bf_16 e = absent check_de15729894bf_16.mode ↔ eligible check_de15729894bf_16 e ∧
      e.confirms check_de15729894bf_16.conduct = .no ∧ e.refutes check_de15729894bf_16.conduct = .yes) ∧
    (review check_de15729894bf_16 e = .conflict ↔ eligible check_de15729894bf_16 e ∧
      e.confirms check_de15729894bf_16.conduct = .yes ∧ e.refutes check_de15729894bf_16.conduct = .yes) :=
  outcomes check_de15729894bf_16 e
example : tests check_de15729894bf_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十四条（节选）　城市更新项目需要缴纳或者补缴土地价款的，应当以市场评估价为基础，并考虑土地整理、移交的公益用地或者建筑、配建的市政基础设施或者公共服务设施，以及多地块联动改造等成本，综合确定土地价款。
应为事项正反记录核对
-/
def check_58fa8103b34b_24 : Rule :=
  ⟨"城市更新项目需要缴纳或者补缴土地价款的，", .duty, "以市场评估价为基础，并考虑土地整理、移交的公益用地或者建筑、配建的市政基础设施或者公共服务设施，以及多地块联动改造等成本，综合确定土地价款"⟩
theorem rule_58fa8103b34b_24 (e : Evidence) :
    (review check_58fa8103b34b_24 e = present check_58fa8103b34b_24.mode ↔ eligible check_58fa8103b34b_24 e ∧
      e.confirms check_58fa8103b34b_24.conduct = .yes ∧ e.refutes check_58fa8103b34b_24.conduct = .no) ∧
    (review check_58fa8103b34b_24 e = absent check_58fa8103b34b_24.mode ↔ eligible check_58fa8103b34b_24 e ∧
      e.confirms check_58fa8103b34b_24.conduct = .no ∧ e.refutes check_58fa8103b34b_24.conduct = .yes) ∧
    (review check_58fa8103b34b_24 e = .conflict ↔ eligible check_58fa8103b34b_24 e ∧
      e.confirms check_58fa8103b34b_24.conduct = .yes ∧ e.refutes check_58fa8103b34b_24.conduct = .yes) :=
  outcomes check_58fa8103b34b_24 e
example : tests check_58fa8103b34b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十一条（节选）　设立文物经营单位，应当依法报省文物行政主管部门批准。
应为事项正反记录核对
-/
def check_2e2051e25932_21 : Rule :=
  ⟨"设立文物经营单位，", .duty, "依法报省文物行政主管部门批准"⟩
theorem rule_2e2051e25932_21 (e : Evidence) :
    (review check_2e2051e25932_21 e = present check_2e2051e25932_21.mode ↔ eligible check_2e2051e25932_21 e ∧
      e.confirms check_2e2051e25932_21.conduct = .yes ∧ e.refutes check_2e2051e25932_21.conduct = .no) ∧
    (review check_2e2051e25932_21 e = absent check_2e2051e25932_21.mode ↔ eligible check_2e2051e25932_21 e ∧
      e.confirms check_2e2051e25932_21.conduct = .no ∧ e.refutes check_2e2051e25932_21.conduct = .yes) ∧
    (review check_2e2051e25932_21 e = .conflict ↔ eligible check_2e2051e25932_21 e ∧
      e.confirms check_2e2051e25932_21.conduct = .yes ∧ e.refutes check_2e2051e25932_21.conduct = .yes) :=
  outcomes check_2e2051e25932_21 e
example : tests check_2e2051e25932_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十三条（节选）　大数据主管部门应当建立公共数据共享管理和供需对接机制，根据公共数据资源目录和共享需求形成供需目录清单。
应为事项正反记录核对
-/
def check_d4fabcc0b2f3_13 : Rule :=
  ⟨"大数据主管部门", .duty, "建立公共数据共享管理和供需对接机制，根据公共数据资源目录和共享需求形成供需目录清单"⟩
theorem rule_d4fabcc0b2f3_13 (e : Evidence) :
    (review check_d4fabcc0b2f3_13 e = present check_d4fabcc0b2f3_13.mode ↔ eligible check_d4fabcc0b2f3_13 e ∧
      e.confirms check_d4fabcc0b2f3_13.conduct = .yes ∧ e.refutes check_d4fabcc0b2f3_13.conduct = .no) ∧
    (review check_d4fabcc0b2f3_13 e = absent check_d4fabcc0b2f3_13.mode ↔ eligible check_d4fabcc0b2f3_13 e ∧
      e.confirms check_d4fabcc0b2f3_13.conduct = .no ∧ e.refutes check_d4fabcc0b2f3_13.conduct = .yes) ∧
    (review check_d4fabcc0b2f3_13 e = .conflict ↔ eligible check_d4fabcc0b2f3_13 e ∧
      e.confirms check_d4fabcc0b2f3_13.conduct = .yes ∧ e.refutes check_d4fabcc0b2f3_13.conduct = .yes) :=
  outcomes check_d4fabcc0b2f3_13 e
example : tests check_d4fabcc0b2f3_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十二条（节选）　市、吴中区农业农村主管部门应当会同市场监督管理、大数据等部门，开发洞庭山碧螺春茶数字化管理系统，包括茶园管理、产量核定、专用标识申领和转换、产地溯源、投诉处理等功能，实现洞庭山碧螺春茶种植、采摘、加工、包装、销售等全流程数字化、可追溯管理。
应为事项正反记录核对
-/
def check_00c0b51e63f3_12 : Rule :=
  ⟨"市、吴中区农业农村主管部门", .duty, "会同市场监督管理、大数据等部门，开发洞庭山碧螺春茶数字化管理系统，包括茶园管理、产量核定、专用标识申领和转换、产地溯源、投诉处理等功能，实现洞庭山碧螺春茶种植、采摘、加工、包装、销售等全流程数字化、可追溯管理"⟩
theorem rule_00c0b51e63f3_12 (e : Evidence) :
    (review check_00c0b51e63f3_12 e = present check_00c0b51e63f3_12.mode ↔ eligible check_00c0b51e63f3_12 e ∧
      e.confirms check_00c0b51e63f3_12.conduct = .yes ∧ e.refutes check_00c0b51e63f3_12.conduct = .no) ∧
    (review check_00c0b51e63f3_12 e = absent check_00c0b51e63f3_12.mode ↔ eligible check_00c0b51e63f3_12 e ∧
      e.confirms check_00c0b51e63f3_12.conduct = .no ∧ e.refutes check_00c0b51e63f3_12.conduct = .yes) ∧
    (review check_00c0b51e63f3_12 e = .conflict ↔ eligible check_00c0b51e63f3_12 e ∧
      e.confirms check_00c0b51e63f3_12.conduct = .yes ∧ e.refutes check_00c0b51e63f3_12.conduct = .yes) :=
  outcomes check_00c0b51e63f3_12 e
example : tests check_00c0b51e63f3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第十六条（节选）　生态补偿资金应当用于维护生态环境、发展生态经济、补偿集体经济组织成员等。
应为事项正反记录核对
-/
def check_e4caa582a66f_16 : Rule :=
  ⟨"生态补偿资金", .duty, "用于维护生态环境、发展生态经济、补偿集体经济组织成员等"⟩
theorem rule_e4caa582a66f_16 (e : Evidence) :
    (review check_e4caa582a66f_16 e = present check_e4caa582a66f_16.mode ↔ eligible check_e4caa582a66f_16 e ∧
      e.confirms check_e4caa582a66f_16.conduct = .yes ∧ e.refutes check_e4caa582a66f_16.conduct = .no) ∧
    (review check_e4caa582a66f_16 e = absent check_e4caa582a66f_16.mode ↔ eligible check_e4caa582a66f_16 e ∧
      e.confirms check_e4caa582a66f_16.conduct = .no ∧ e.refutes check_e4caa582a66f_16.conduct = .yes) ∧
    (review check_e4caa582a66f_16 e = .conflict ↔ eligible check_e4caa582a66f_16 e ∧
      e.confirms check_e4caa582a66f_16.conduct = .yes ∧ e.refutes check_e4caa582a66f_16.conduct = .yes) :=
  outcomes check_e4caa582a66f_16 e
example : tests check_e4caa582a66f_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第十八条（节选）　生活垃圾分类投放管理责任人应当按照生活垃圾分类收集容器的类别、标识、规格要求，合理配置生活垃圾分类收集容器。
应为事项正反记录核对
-/
def check_bf401be61809_18 : Rule :=
  ⟨"生活垃圾分类投放管理责任人", .duty, "按照生活垃圾分类收集容器的类别、标识、规格要求，合理配置生活垃圾分类收集容器"⟩
theorem rule_bf401be61809_18 (e : Evidence) :
    (review check_bf401be61809_18 e = present check_bf401be61809_18.mode ↔ eligible check_bf401be61809_18 e ∧
      e.confirms check_bf401be61809_18.conduct = .yes ∧ e.refutes check_bf401be61809_18.conduct = .no) ∧
    (review check_bf401be61809_18 e = absent check_bf401be61809_18.mode ↔ eligible check_bf401be61809_18 e ∧
      e.confirms check_bf401be61809_18.conduct = .no ∧ e.refutes check_bf401be61809_18.conduct = .yes) ∧
    (review check_bf401be61809_18 e = .conflict ↔ eligible check_bf401be61809_18 e ∧
      e.confirms check_bf401be61809_18.conduct = .yes ∧ e.refutes check_bf401be61809_18.conduct = .yes) :=
  outcomes check_bf401be61809_18 e
example : tests check_bf401be61809_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十七条（节选）　受委托的单位不得转委托或者变相转委托电梯安装、修理、改造业务。
禁止事项正反记录核对
-/
def check_e4260a4354b5_17 : Rule :=
  ⟨"受委托的单位", .ban, "转委托或者变相转委托电梯安装、修理、改造业务"⟩
theorem rule_e4260a4354b5_17 (e : Evidence) :
    (review check_e4260a4354b5_17 e = present check_e4260a4354b5_17.mode ↔ eligible check_e4260a4354b5_17 e ∧
      e.confirms check_e4260a4354b5_17.conduct = .yes ∧ e.refutes check_e4260a4354b5_17.conduct = .no) ∧
    (review check_e4260a4354b5_17 e = absent check_e4260a4354b5_17.mode ↔ eligible check_e4260a4354b5_17 e ∧
      e.confirms check_e4260a4354b5_17.conduct = .no ∧ e.refutes check_e4260a4354b5_17.conduct = .yes) ∧
    (review check_e4260a4354b5_17 e = .conflict ↔ eligible check_e4260a4354b5_17 e ∧
      e.confirms check_e4260a4354b5_17.conduct = .yes ∧ e.refutes check_e4260a4354b5_17.conduct = .yes) :=
  outcomes check_e4260a4354b5_17 e
example : tests check_e4260a4354b5_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第二十四条（节选）　监护人应当履行对被监护人安全、文明使用电梯的监护职责。
应为事项正反记录核对
-/
def check_e4260a4354b5_24 : Rule :=
  ⟨"监护人", .duty, "履行对被监护人安全、文明使用电梯的监护职责"⟩
theorem rule_e4260a4354b5_24 (e : Evidence) :
    (review check_e4260a4354b5_24 e = present check_e4260a4354b5_24.mode ↔ eligible check_e4260a4354b5_24 e ∧
      e.confirms check_e4260a4354b5_24.conduct = .yes ∧ e.refutes check_e4260a4354b5_24.conduct = .no) ∧
    (review check_e4260a4354b5_24 e = absent check_e4260a4354b5_24.mode ↔ eligible check_e4260a4354b5_24 e ∧
      e.confirms check_e4260a4354b5_24.conduct = .no ∧ e.refutes check_e4260a4354b5_24.conduct = .yes) ∧
    (review check_e4260a4354b5_24 e = .conflict ↔ eligible check_e4260a4354b5_24 e ∧
      e.confirms check_e4260a4354b5_24.conduct = .yes ∧ e.refutes check_e4260a4354b5_24.conduct = .yes) :=
  outcomes check_e4260a4354b5_24 e
example : tests check_e4260a4354b5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十五条（节选）　客运班线经营者变更班次、起始地或者目的地的，应当向原许可机关提出申请，重新办理行政许可手续。
应为事项正反记录核对
-/
def check_03489d847355_15 : Rule :=
  ⟨"客运班线经营者变更班次、起始地或者目的地的，", .duty, "向原许可机关提出申请，重新办理行政许可手续"⟩
theorem rule_03489d847355_15 (e : Evidence) :
    (review check_03489d847355_15 e = present check_03489d847355_15.mode ↔ eligible check_03489d847355_15 e ∧
      e.confirms check_03489d847355_15.conduct = .yes ∧ e.refutes check_03489d847355_15.conduct = .no) ∧
    (review check_03489d847355_15 e = absent check_03489d847355_15.mode ↔ eligible check_03489d847355_15 e ∧
      e.confirms check_03489d847355_15.conduct = .no ∧ e.refutes check_03489d847355_15.conduct = .yes) ∧
    (review check_03489d847355_15 e = .conflict ↔ eligible check_03489d847355_15 e ∧
      e.confirms check_03489d847355_15.conduct = .yes ∧ e.refutes check_03489d847355_15.conduct = .yes) :=
  outcomes check_03489d847355_15 e
example : tests check_03489d847355_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
